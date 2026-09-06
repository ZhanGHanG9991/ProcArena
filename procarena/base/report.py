"""What the run actually did, in the two forms it is read in.

`report.json` is for the next tool; `report.md` is for a person deciding whether the run
is trustworthy.  Both are rebuildable from `run.jsonl` and the task artefacts, so a run
that was killed before its report can still produce one.

The numbers here are the ones design 10 estimated from assumptions.  Printing them next to
each other is the point of the report: the design says every rate in it is an assumption,
and this is where the measurement replaces it.
"""

from __future__ import annotations

import json
from collections import Counter, defaultdict
from pathlib import Path


def _trace_cost(run_dir: Path, task_id: str) -> float | None:
    """One task's own spend, summed from its trace.

    The trace is the authority for per-task cost: it holds one line per model call with
    that call's bill, so the sum is exact and is recoverable even for a run whose
    summaries were written by an older version of the pipeline.
    """
    path = run_dir / "trace" / f"{task_id}.jsonl"
    if not path.is_file():
        return None
    total = 0.0
    seen = False
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        event = json.loads(line)
        if event.get("kind") == "model_call":
            total += float(event.get("cost_usd") or 0.0)
            seen = True
    return total if seen else None


def gather(run_dir: Path) -> dict:
    summaries = []
    lines = (run_dir / "run.jsonl")
    if lines.is_file():
        for line in lines.read_text(encoding="utf-8").splitlines():
            if line.strip():
                summaries.append(json.loads(line))
    # A task can appear twice if the run was resumed after a partial write; last wins.
    latest = {item["task_id"]: item for item in summaries}
    for task_id, item in latest.items():
        measured = _trace_cost(run_dir, task_id)
        if measured is not None:
            item["cost_usd"] = round(measured, 5)
    return {"outcomes": list(latest.values())}


def _gate_stats(run_dir: Path) -> dict:
    """The S3 flag rates design 10 could only assume."""
    screens = Counter()
    adjudications = Counter()
    regenerations = 0
    for path in sorted((run_dir / "tasks").glob("*.json")):
        gate = json.loads(path.read_text(encoding="utf-8")).get("base_task", {}).get("gate", {})
        for index, verdict in enumerate(gate.get("screens") or [], 1):
            screens[f"pass{index}:{verdict}"] += 1
        if gate.get("adjudicated"):
            adjudications[f"genuine={bool(gate.get('genuine'))}"] += 1
        regenerations += int(gate.get("regenerations") or 0)
    for path in sorted((run_dir / "drops").glob("*.json")):
        gate = json.loads(path.read_text(encoding="utf-8")).get("gate") or {}
        for index, verdict in enumerate(gate.get("screens") or [], 1):
            screens[f"pass{index}:{verdict}"] += 1
        if gate.get("adjudicated"):
            adjudications[f"genuine={bool(gate.get('genuine'))}"] += 1
        regenerations += int(gate.get("regenerations") or 0)
    return {"screens": dict(screens), "adjudications": dict(adjudications),
            "regenerations": regenerations}


def _complexity_stats(run_dir: Path) -> dict:
    risen = Counter()
    rounds_attempts = Counter()
    for path in sorted((run_dir / "tasks").glob("*.json")):
        block = json.loads(path.read_text(encoding="utf-8")).get("base_task", {})
        before = block.get("complexity", {}).get("before", {})
        after = block.get("complexity", {}).get("after", {})
        for axis, value in after.items():
            if value > before.get(axis, 0):
                risen[axis] += 1
        for item in block.get("rounds") or []:
            rounds_attempts[item.get("attempts", 1)] += 1
    return {"axes_increased": dict(risen.most_common()),
            "round_attempts": dict(sorted(rounds_attempts.items()))}


def _calls_stats(run_dir: Path) -> dict:
    accepted = []
    attempts = Counter()
    for path in sorted((run_dir / "tasks").glob("*.json")):
        meta = json.loads(path.read_text(encoding="utf-8")).get("base_task", {}).get("calls_meta", {})
        accepted.append(int(meta.get("accepted") or 0))
        attempts[meta.get("attempts", 1)] += 1
    return {
        "suites": len(accepted),
        "mean_accepted_calls": round(sum(accepted) / len(accepted), 2) if accepted else 0,
        "min_accepted_calls": min(accepted) if accepted else 0,
        "max_accepted_calls": max(accepted) if accepted else 0,
        "call_attempts": dict(sorted(attempts.items())),
    }


def build(run_dir: Path, ledger: dict | None = None) -> dict:
    data = gather(run_dir)
    outcomes = data["outcomes"]
    statuses = Counter(item["status"] for item in outcomes)
    by_scenario: dict = defaultdict(Counter)
    for item in outcomes:
        by_scenario[f"{item['dialect']}_{item['scenario']}"][item["status"]] += 1

    survivors = statuses.get("ok", 0)
    total = len(outcomes)
    costs = [item.get("cost_usd", 0.0) for item in outcomes]
    seconds = [item.get("seconds", 0.0) for item in outcomes]

    report = {
        "run": run_dir.name,
        "tasks": total,
        "survivors": survivors,
        "survival_rate": round(survivors / total, 4) if total else 0.0,
        "statuses": dict(statuses.most_common()),
        "by_scenario": {key: dict(value) for key, value in sorted(by_scenario.items())},
        "cost": {
            "total_usd": round(sum(costs), 4),
            "mean_per_task_usd": round(sum(costs) / total, 4) if total else 0.0,
            "max_per_task_usd": round(max(costs), 4) if costs else 0.0,
            "projected_1800_usd": round(sum(costs) / total * 1800, 2) if total else 0.0,
        },
        "latency": {
            "mean_task_seconds": round(sum(seconds) / total, 1) if total else 0.0,
            "max_task_seconds": round(max(seconds), 1) if seconds else 0.0,
        },
        "gate": _gate_stats(run_dir),
        "complexity": _complexity_stats(run_dir),
        "calls": _calls_stats(run_dir),
    }
    if ledger:
        report["ledger"] = ledger
    (run_dir / "report.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    (run_dir / "report.md").write_text(render(report), encoding="utf-8")
    return report


def _table(rows: list[tuple], header: tuple) -> str:
    lines = ["| " + " | ".join(header) + " |",
             "| " + " | ".join("---" for _ in header) + " |"]
    lines += ["| " + " | ".join(str(cell) for cell in row) + " |" for row in rows]
    return "\n".join(lines)


def render(report: dict) -> str:
    parts = [f"# Base-task run `{report['run']}`", ""]
    parts.append(f"{report['survivors']} / {report['tasks']} tasks survived "
                 f"({report['survival_rate'] * 100:.1f}%).")
    parts.append("")

    parts.append("## Outcomes")
    parts.append(_table([(status, count) for status, count in report["statuses"].items()],
                        ("status", "tasks")))
    parts.append("")

    parts.append("## By scenario")
    rows = [(key, sum(value.values()), value.get("ok", 0),
             ", ".join(f"{k}:{v}" for k, v in value.items() if k != "ok") or "-")
            for key, value in report["by_scenario"].items()]
    parts.append(_table(rows, ("dataset", "tasks", "ok", "drops")))
    parts.append("")

    cost, latency = report["cost"], report["latency"]
    parts.append("## Cost and latency (measured)")
    parts.append(_table([
        ("total", f"${cost['total_usd']:.2f}"),
        ("mean per task", f"${cost['mean_per_task_usd']:.3f}"),
        ("max per task", f"${cost['max_per_task_usd']:.3f}"),
        ("projected, 1,800 records", f"${cost['projected_1800_usd']:.0f}"),
        ("mean task latency", f"{latency['mean_task_seconds'] / 60:.1f} min"),
        ("max task latency", f"{latency['max_task_seconds'] / 60:.1f} min"),
    ], ("", "measured")))
    parts.append("")

    gate = report["gate"]
    parts.append("## S3 faithfulness gate")
    parts.append(_table(sorted(gate["screens"].items()), ("screen", "count")) or "(none)")
    parts.append("")
    parts.append(f"Adjudications: {gate['adjudications'] or '{}'} · "
                 f"regenerations: {gate['regenerations']}")
    parts.append("")

    complexity = report["complexity"]
    parts.append("## S1 difficulty enhancement")
    parts.append("Axes increased, over surviving tasks:")
    parts.append(_table(sorted(complexity["axes_increased"].items(),
                               key=lambda pair: -pair[1]), ("axis", "tasks")) or "(none)")
    parts.append("")
    parts.append(f"Attempts needed per round (attempts -> rounds): "
                 f"{complexity['round_attempts']}")
    parts.append("")

    calls = report["calls"]
    parts.append("## S4 call suites")
    parts.append(_table([
        ("suites", calls["suites"]),
        ("mean accepted calls", calls["mean_accepted_calls"]),
        ("min / max accepted", f"{calls['min_accepted_calls']} / {calls['max_accepted_calls']}"),
        ("attempts -> suites", calls["call_attempts"]),
    ], ("", "value")))
    parts.append("")
    if "ledger" in report:
        parts.append("## Model spend")
        rows = [(key, value["calls"], value["input_tokens"], value["output_tokens"],
                 f"${value['cost_usd']:.2f}")
                for key, value in report["ledger"].get("by_model", {}).items()]
        parts.append(_table(rows, ("model/effort", "calls", "in", "out", "cost")))
        parts.append("")
    return "\n".join(parts)
