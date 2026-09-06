"""What a single-turn run actually did, in the two forms it is read in.

Same split as the base-task report: `report.json` for the next tool, `report.md` for a
person deciding whether the run is trustworthy.  What is worth reporting is different,
though.  There are no gate flag rates to measure here, because there are no gates; what
this report has to show instead is that every recipe's identity check ran and passed, and
how far each prompt was actually cut -- the subtraction is the design's whole claim, and
"the prompt shrank by 4%" would mean it did not happen.
"""

from __future__ import annotations

import json
from collections import Counter, defaultdict
from pathlib import Path


def _trace_cost(run_dir: Path, task_id: str) -> float | None:
    path = run_dir / "trace" / f"{task_id}.jsonl"
    if not path.is_file():
        return None
    total, seen = 0.0, False
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        event = json.loads(line)
        if event.get("kind") == "model_call":
            total += float(event.get("cost_usd") or 0.0)
            seen = True
    return total if seen else None


def tasks(run_dir: Path) -> list[dict]:
    found = []
    for folder in sorted((run_dir / "tasks").iterdir()):
        path = folder / "task.json" if folder.is_dir() else folder
        if path.is_file() and path.suffix == ".json":
            found.append(json.loads(path.read_text(encoding="utf-8")))
    return found


def gather(run_dir: Path) -> list[dict]:
    summaries = []
    lines = run_dir / "run.jsonl"
    if lines.is_file():
        for line in lines.read_text(encoding="utf-8").splitlines():
            if line.strip():
                summaries.append(json.loads(line))
    latest = {item["task_id"]: item for item in summaries}
    for task_id, item in latest.items():
        measured = _trace_cost(run_dir, task_id)
        if measured is not None:
            item["cost_usd"] = round(measured, 5)
    return list(latest.values())


def _subtraction(records: list[dict]) -> dict:
    """How much shorter the single-turn prompt is, per sub-scenario.

    B3 is expected to sit at 0%: it is the one sub-scenario that subtracts nothing, and a
    non-zero figure there would mean the pipeline had cut a prompt it must not touch.
    """
    by_scenario: dict = defaultdict(list)
    for record in records:
        block = record.get("single_turn", {}).get("prompt_chars", {})
        before, after = block.get("wellrounded", 0), block.get("singleturn", 0)
        if before:
            by_scenario[record["scenario"]].append((before, after))
    out = {}
    for scenario, pairs in sorted(by_scenario.items()):
        before = sum(pair[0] for pair in pairs)
        after = sum(pair[1] for pair in pairs)
        out[scenario] = {"tasks": len(pairs),
                         "mean_wellrounded_chars": round(before / len(pairs)),
                         "mean_singleturn_chars": round(after / len(pairs)),
                         "removed_pct": round(100 * (1 - after / before), 1)}
    return out


def _identity(records: list[dict]) -> dict:
    checks: dict = defaultdict(Counter)
    for record in records:
        identity = record.get("single_turn", {}).get("identity", {})
        checks[record["scenario"]][
            f"{identity.get('check', '?')}:{'pass' if identity.get('passed') else 'FAIL'}"
        ] += 1
    return {scenario: dict(counter) for scenario, counter in sorted(checks.items())}


def _materials(records: list[dict]) -> dict:
    kinds: Counter = Counter()
    for record in records:
        for material in record.get("materials") or []:
            kinds[material["kind"]] += 1
    return dict(kinds.most_common())


def build(run_dir: Path, ledger: dict | None = None) -> dict:
    outcomes = gather(run_dir)
    records = tasks(run_dir)
    statuses = Counter(item["status"] for item in outcomes)
    by_scenario: dict = defaultdict(Counter)
    for item in outcomes:
        by_scenario[f"{item['dialect']}_{item['scenario']}"][item["status"]] += 1

    total = len(outcomes)
    costs = [item.get("cost_usd", 0.0) for item in outcomes]
    seconds = [item.get("seconds", 0.0) for item in outcomes]

    report = {
        "run": run_dir.name,
        "stage": "singleturn",
        "tasks": total,
        "survivors": statuses.get("ok", 0),
        "survival_rate": round(statuses.get("ok", 0) / total, 4) if total else 0.0,
        "statuses": dict(statuses.most_common()),
        "by_scenario": {key: dict(value) for key, value in sorted(by_scenario.items())},
        "identity": _identity(records),
        "subtraction": _subtraction(records),
        "materials": _materials(records),
        "grading": dict(Counter(
            f"{(record.get('grading') or {}).get('submission', '?')}"
            f"+{'+'.join((record.get('grading') or {}).get('checks') or [])}"
            for record in records).most_common()),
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
    parts = [f"# Single-turn run `{report['run']}`", "",
             f"{report['survivors']} / {report['tasks']} base tasks became single-turn "
             f"tasks ({report['survival_rate'] * 100:.1f}%).", ""]

    parts.append("## Outcomes")
    parts.append(_table(list(report["statuses"].items()), ("status", "tasks")))
    parts.append("")

    parts.append("## By scenario")
    rows = [(key, sum(value.values()), value.get("ok", 0),
             ", ".join(f"{k}:{v}" for k, v in value.items() if k != "ok") or "-")
            for key, value in report["by_scenario"].items()]
    parts.append(_table(rows, ("dataset", "tasks", "ok", "drops")))
    parts.append("")

    parts.append("## T2 identity checks")
    parts.append(_table([(scenario, ", ".join(f"{k} ({v})" for k, v in checks.items()))
                         for scenario, checks in report["identity"].items()],
                        ("scenario", "check")))
    parts.append("")

    parts.append("## Subtraction")
    parts.append("How much of the well-rounded prompt the single-turn prompt no longer "
                 "carries. B3 subtracts nothing by design, so 0% there is correct.")
    parts.append("")
    parts.append(_table([(scenario, value["tasks"], value["mean_wellrounded_chars"],
                          value["mean_singleturn_chars"], f"{value['removed_pct']}%")
                         for scenario, value in report["subtraction"].items()],
                        ("scenario", "tasks", "well-rounded chars", "single-turn chars",
                         "removed")))
    parts.append("")

    parts.append("## Materials")
    parts.append(_table(list(report["materials"].items()), ("kind", "files")))
    parts.append("")

    parts.append("## Grading criteria")
    parts.append(_table(list(report["grading"].items()), ("submission + checks", "tasks")))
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

    if "ledger" in report:
        parts.append("## Model spend")
        parts.append(_table([(key, value["calls"], value["input_tokens"],
                              value["output_tokens"], f"${value['cost_usd']:.2f}")
                             for key, value in report["ledger"].get("by_model", {}).items()],
                            ("model/effort", "calls", "in", "out", "cost")))
        parts.append("")
    return "\n".join(parts)
