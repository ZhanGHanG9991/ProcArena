"""What a multi-turn run actually did, in the two forms it is read in.

The number that matters here is not "how many tasks survived" -- it is **what the oracle
holds**.  A run of 24 tasks with an average of two entries each is a run that mostly
failed to perturb anything, and it would still report 24 successes.  So the report is
built around the per-operator entry counts, the share of each surface that moved, and the
reversion verdict, which is the record's claim that design 2.2 holds.
"""

from __future__ import annotations

import json
from collections import Counter, defaultdict
from pathlib import Path

from ..single.report import gather, tasks


def build(run_dir: Path, ledger: dict | None = None) -> dict:
    records = tasks(run_dir)
    outcomes = gather(run_dir)
    by_scenario: dict[str, dict] = defaultdict(
        lambda: {"tasks": 0, "jargon": 0, "commonsense": 0, "reasoning": 0, "mask": 0,
                 "contradiction": 0, "env_contradiction": 0,
                 "entries": 0, "reverted": 0, "surface_delta": []})

    for record in records:
        block = record.get("multi_turn") or {}
        row = by_scenario[record["scenario"]]
        row["tasks"] += 1
        row["reverted"] += 1 if block.get("revert_verified") else 0
        for entry in record.get("oracle") or []:
            row[entry["op"]] += 1
            row["entries"] += 1
        before = (block.get("prompt_chars") or {}).get("singleturn") or 0
        after = (block.get("prompt_chars") or {}).get("multiturn") or 0
        if before:
            row["surface_delta"].append(round(100 * (after - before) / before, 1))

    summary = {
        "run": run_dir.name,
        "single_run": (records[0].get("multi_turn") or {}).get("single_run")
                      if records else "",
        "tasks": len(records),
        "drops": Counter(item["status"] for item in outcomes if item["status"] != "ok"),
        "stages": Counter(item.get("stage", "") for item in outcomes
                          if item["status"] != "ok"),
        "scenarios": {name: {**row,
                             "prompt_delta_pct": (round(sum(row["surface_delta"])
                                                        / len(row["surface_delta"]), 1)
                                                  if row["surface_delta"] else 0.0)}
                      for name, row in sorted(by_scenario.items())},
        "cost_usd": round(sum(float(item.get("cost_usd") or 0) for item in outcomes), 4),
        "seconds": round(sum(float(item.get("seconds") or 0) for item in outcomes), 1),
        "ledger": ledger or {},
    }
    for row in summary["scenarios"].values():
        row.pop("surface_delta", None)
    (run_dir / "report.json").write_text(
        json.dumps(summary, ensure_ascii=False, indent=2, default=str), encoding="utf-8")
    (run_dir / "report.md").write_text(render(summary), encoding="utf-8")
    return summary


def render(summary: dict) -> str:
    lines = [f"# Multi-turn run `{summary['run']}`", "",
             f"From single-turn run `{summary.get('single_run') or '?'}`. "
             f"{summary['tasks']} task(s) built.", "",
             "## Oracle, per sub-scenario", "",
             "| scenario | tasks | J | S | R | M | C | E | entries/task | reverted | prompt |",
             "| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |"]
    for name, row in summary["scenarios"].items():
        per = row["entries"] / row["tasks"] if row["tasks"] else 0
        lines.append(f"| {name} | {row['tasks']} | {row['jargon']} | "
                     f"{row.get('commonsense', 0)} | {row.get('reasoning', 0)} | "
                     f"{row['mask']} | {row['contradiction']} | "
                     f"{row.get('env_contradiction', 0)} | {per:.1f} | "
                     f"{row['reverted']}/{row['tasks']} | "
                     f"{row['prompt_delta_pct']:+.1f}% |")

    if summary["drops"]:
        lines += ["", "## Drops", "", "| status | stage | count |", "| --- | --- | --- |"]
        for status, count in sorted(summary["drops"].items(), key=lambda kv: -kv[1]):
            lines.append(f"| {status} | | {count} |")

    lines += ["", "## Cost and latency (measured)", "",
              "|  | measured |", "| --- | --- |",
              f"| total | ${summary['cost_usd']:.2f} |",
              f"| mean per task | ${summary['cost_usd'] / max(1, summary['tasks']):.3f} |",
              f"| mean task latency | "
              f"{summary['seconds'] / max(1, summary['tasks']) / 60:.1f} min |"]

    ledger = summary.get("ledger") or {}
    if ledger.get("by_model"):
        lines += ["", "## Model spend", "", "| model | calls | in | out | cost |",
                  "| --- | --- | --- | --- | --- |"]
        for label, item in sorted(ledger["by_model"].items()):
            lines.append(f"| {label} | {item.get('calls', 0)} | "
                         f"{item.get('input_tokens', 0)} | "
                         f"{item.get('output_tokens', 0)} | "
                         f"${float(item.get('cost_usd', 0)):.3f} |")
    return "\n".join(lines) + "\n"
