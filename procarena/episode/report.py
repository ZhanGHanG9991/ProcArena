"""The run-level rollup, in the same two forms every other stage produces.

What it reports is deliberately not a score.  Per operator it reports **recovery** -- how
often a J, M or C entry was obtained at all -- because that is the quantity the three
operators were separated to make separable, and it is readable without any decision about
how to weigh it.  `entries per question` is next to it because the two together say
whether the solver asked well or simply asked a lot.
"""

from __future__ import annotations

import json
from collections import Counter, defaultdict
from pathlib import Path

from . import tokens as tokens_module

OPS = ("jargon", "commonsense", "reasoning", "mask", "contradiction",
       "env_contradiction")


def _loc_block(records: list) -> dict:
    """The loc channel's rollup, present only in a run that had one."""
    blocks = [item["loc"] for item in records if item.get("loc")]
    if not blocks:
        return {}
    # Summed per episode, not pooled: `N1` in one task and `N1` in another are different
    # items, so a union over ids would count a whole run's coverage as at most twelve.
    used = sum(len(block.get("items_used") or []) for block in blocks)
    return {"loc": {
        "answers": sum(block.get("answers", 0) for block in blocks),
        "refused": sum(block.get("refused", 0) for block in blocks),
        "blocked": sum(block.get("blocked", 0) for block in blocks),
        "none": sum(block.get("none", 0) for block in blocks),
        "items_used": used,
        "inventory": sum(block.get("inventory_size", 0) for block in blocks),
        "episodes": len(blocks),
    }}


def token_report(records: list) -> dict:
    """Per-task token statistics, and the run total summed from them.

    Summed from the records rather than read off the run ledger on purpose: `--resume`
    reads a finished episode back off disk without touching this process's ledger, so the
    manifest's `cost` is this process's spend and only this is the run's.

    `per_task` is the point of the block.  A run-level total is what a manifest already
    had; what was missing was the per-task number, and every task carries its own -- the
    solver's input and output tokens, summed over however many turns the episode took.
    """
    per_task, total = [], tokens_module.zero()
    counted = 0
    for record in records:
        block = record.get("tokens")
        if not block:
            # A run from before token statistics existed. Absent, not zero: reporting it
            # as zero would make an unmeasured run read as a free one.
            continue
        counted += 1
        per_task.append({
            "task_id": record.get("task_id", "?"),
            "scenario": record.get("scenario", "?"),
            "dialect": record.get("dialect", "?"),
            "stage": record.get("stage", ""),
            "steps": record.get("steps", 0),
            "turns": block.get("turns", 0),
            "input_tokens": block.get("input_tokens", 0),
            "output_tokens": block.get("output_tokens", 0),
            "cached_input_tokens": block.get("cached_input_tokens", 0),
            "max_input_tokens": block.get("max_input_tokens", 0),
            "cost_usd": block.get("cost_usd", 0.0),
            "harness_cost_usd": (block.get("harness") or {}).get("cost_usd", 0.0),
        })
        tokens_module.add(total, block)
    if not counted:
        return {}
    total["episodes"] = counted
    total["missing"] = len(records) - counted
    total["per_episode"] = {
        "input_tokens": round(total["input_tokens"] / counted),
        "output_tokens": round(total["output_tokens"] / counted),
        "cost_usd": round(total["cost_usd"] / counted, 4),
    }
    total["per_task"] = sorted(per_task, key=lambda item: item["task_id"])
    return total


def summarise(records: list) -> dict:
    per_scenario: dict = defaultdict(lambda: {"episodes": 0, "submitted": 0,
                                              "recovered": 0, "oracle": 0, "steps": 0})
    per_op = {op: {"entries": 0, "recovered": 0, "suppressed": 0, "refuted": 0}
              for op in OPS}
    terminations: Counter = Counter()
    questions: Counter = Counter()
    tools: Counter = Counter()
    asked = revealed = 0

    for record in records:
        scenario = record.get("scenario", "?")
        slot = per_scenario[scenario]
        slot["episodes"] += 1
        slot["submitted"] += int(bool(record.get("submitted")))
        slot["recovered"] += record.get("recovered", 0)
        slot["oracle"] += record.get("oracle_size", 0)
        slot["steps"] += record.get("steps", 0)
        terminations[record.get("termination", "?")] += 1
        for key, value in (record.get("questions") or {}).items():
            questions[key] += value
        for key, value in (record.get("tools") or {}).items():
            tools[key] += value
        counted = (record.get("questions") or {})
        asked += counted.get("ask_user", 0) + counted.get("ask_selector", 0)
        for entry in record.get("recovery") or []:
            op = entry.get("op", "")
            if op not in per_op:
                continue
            per_op[op]["entries"] += 1
            per_op[op]["recovered"] += int(entry.get("revealed_at") is not None)
            per_op[op]["suppressed"] += entry.get("suppressed", 0)
            per_op[op]["refuted"] += entry.get("refuted", 0)
            revealed += int(entry.get("revealed_at") is not None)

    out = {
        "episodes": len(records),
        "submitted": sum(1 for item in records if item.get("submitted")),
        "malformed_submissions": sum(1 for item in records
                                     if item.get("submission_malformed")),
        "recovered": revealed,
        "oracle_entries": sum(item.get("oracle_size", 0) for item in records),
        "entries_per_question": round(revealed / asked, 2) if asked else 0.0,
        "fallback_answers": sum(item.get("fallback_answers", 0) for item in records),
        **_loc_block(records),
        "per_scenario": {key: dict(value) for key, value in sorted(per_scenario.items())},
        "per_operator": per_op,
        "terminations": dict(terminations.most_common()),
        "questions": dict(questions),
        "tools": dict(tools.most_common()),
    }
    measured = token_report(records)
    if measured:
        out["tokens"] = measured
    budgeted = [item["budget"] for item in records if item.get("budget")]
    if budgeted:
        spend = sum(item.get("spent", 0.0) for item in budgeted)
        by_tool: Counter = Counter()
        wasted: Counter = Counter()
        for item in budgeted:
            for name, value in (item.get("by_tool") or {}).items():
                by_tool[name] += value
            for name, value in (item.get("wasted") or {}).items():
                wasted[name] += value
        out["budget"] = {
            "episodes": len(budgeted),
            "spend": round(spend, 2),
            "spend_per_episode": round(spend / len(budgeted), 2),
            "exhausted": sum(1 for item in budgeted if item.get("exhausted")),
            "recovered_per_10": (round(10 * revealed / spend, 2) if spend else 0.0),
            "by_tool": {name: round(value, 2)
                        for name, value in by_tool.most_common()},
            "wasted": {name: round(value, 2) for name, value in wasted.items()},
        }
    return out


def markdown(summary: dict, manifest: dict) -> str:
    lines = [f"# Episode run `{manifest.get('run', '')}`", ""]
    lines.append(f"Tasks from `{manifest.get('multi_run', '')}`; "
                 f"{summary['episodes']} episodes; "
                 f"{summary['submitted']} submitted; "
                 f"{manifest.get('seconds', 0)}s.")
    cost = (manifest.get("cost") or {}).get("by_role") or {}
    if cost:
        lines.append("")
        lines.append("| Role | Calls | Input | Output | Cost |")
        lines.append("| --- | --- | --- | --- | --- |")
        for role, value in cost.items():
            lines.append(f"| {role} | {value['calls']} | {value['input_tokens']} | "
                         f"{value['output_tokens']} | ${value['cost_usd']} |")

    measured = summary.get("tokens")
    if measured:
        per = measured["per_episode"]
        wasted = measured.get("wasted") or {}
        lines += ["", "## Tokens", "",
                  "Solver only; the harness is reported beside it. Input is the **sum "
                  "over turns**, so it grows with the transcript a multi-turn episode "
                  "re-sends -- that is the cost of interaction, not a context size. "
                  "`max input` is the widest single context.", "",
                  "|  | input | output | cached in | max input | cost |",
                  "| --- | --- | --- | --- | --- | --- |",
                  f"| solver, total | {measured['input_tokens']} | "
                  f"{measured['output_tokens']} | {measured['cached_input_tokens']} | "
                  f"{measured['max_input_tokens']} | ${measured['cost_usd']:.4f} |",
                  f"| solver, per episode | {per['input_tokens']} | "
                  f"{per['output_tokens']} | - | - | ${per['cost_usd']:.4f} |"]
        harness = measured.get("harness") or {}
        if harness.get("calls"):
            lines.append(f"| harness, total | {harness['input_tokens']} | "
                         f"{harness['output_tokens']} | "
                         f"{harness['cached_input_tokens']} | - | "
                         f"${harness['cost_usd']:.4f} |")
        if wasted.get("calls"):
            lines.append(f"| wasted (billed, no reply) | {wasted['input_tokens']} | "
                         f"{wasted['output_tokens']} | - | - | "
                         f"${wasted['cost_usd']:.4f} |")
        if measured.get("missing"):
            lines += ["", f"{measured['missing']} of {summary['episodes']} episodes "
                          f"predate token statistics and are excluded."]

    lines += ["", "## Recovery, per operator", "",
              "| Operator | Entries | Recovered | Suppressed | Refuted |",
              "| --- | --- | --- | --- | --- |"]
    for op, value in summary["per_operator"].items():
        lines.append(f"| {op} | {value['entries']} | {value['recovered']} | "
                     f"{value['suppressed']} | {value['refuted']} |")
    lines += ["", f"Entries per question: **{summary['entries_per_question']}**  ",
              f"Fallback answers: {summary['fallback_answers']}"]

    loc = summary.get("loc")
    if loc:
        lines += ["", "## The loc fallback", "",
                  "|  | value |", "| --- | --- |",
                  f"| answered from the inventory | {loc['answers']} |",
                  f"| refused (code / verdict / steps / scope) | {loc['refused']} |",
                  f"| no item covered it | {loc['none']} |",
                  # The number this channel exists to be able to report: how often the
                  # writer produced something the lint would not let out.  BIRD-INTERACT
                  # reports no equivalent, because its LOC has nothing to report it from.
                  f"| **blocked by the leak lint** | {loc['blocked']} |",
                  f"| inventory items used | {loc['items_used']} of {loc['inventory']} |"]

    lines += ["", "## Per scenario", "",
              "| Scenario | Episodes | Submitted | Recovered / oracle | Mean steps |",
              "| --- | --- | --- | --- | --- |"]
    for scenario, value in summary["per_scenario"].items():
        mean = round(value["steps"] / value["episodes"], 1) if value["episodes"] else 0
        lines.append(f"| {scenario} | {value['episodes']} | {value['submitted']} | "
                     f"{value['recovered']} / {value['oracle']} | {mean} |")

    budget = summary.get("budget")
    if budget:
        lines += ["", "## Budget", "",
                  "|  | value |", "| --- | --- |",
                  f"| spend per episode | {budget['spend_per_episode']} |",
                  f"| exhausted | {budget['exhausted']}/{budget['episodes']} |",
                  f"| entries recovered per 10 budget | {budget['recovered_per_10']} |",
                  f"| wasted (gated asks) | {budget['wasted'].get('gated', 0)} |",
                  f"| wasted (tool errors) | {budget['wasted'].get('tool_error', 0)} |"]
        lines += ["", "| Tool | Spend |", "| --- | --- |"]
        for name, value in budget["by_tool"].items():
            lines.append(f"| {name} | {value} |")

    lines += ["", "## Terminations", "", "| Reason | Episodes |", "| --- | --- |"]
    for reason, count in summary["terminations"].items():
        lines.append(f"| {reason} | {count} |")

    lines += ["", "## Tool use", "", "| Tool | Calls |", "| --- | --- |"]
    for name, count in summary["tools"].items():
        lines.append(f"| {name} | {count} |")
    return "\n".join(lines) + "\n"


def records_of(run_dir: Path) -> list:
    path = run_dir / "run.jsonl"
    if not path.is_file():
        return []
    return [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines()
            if line.strip()]


def write(run_dir: Path) -> dict:
    records = records_of(run_dir)
    manifest_path = run_dir / "manifest.json"
    manifest = (json.loads(manifest_path.read_text(encoding="utf-8"))
                if manifest_path.is_file() else {"run": run_dir.name})
    summary = summarise(records)
    (run_dir / "report.json").write_text(json.dumps(summary, indent=1), encoding="utf-8")
    (run_dir / "report.md").write_text(markdown(summary, manifest), encoding="utf-8")
    return summary


# --- the cross-run summary table --------------------------------------------------------

def summary_table(run_dirs: list[Path]) -> str:
    """One row per scenario x dialect over one or more episode runs, joined with grades.

    This is the validation deliverable: what was injected (per operator), what the
    episodes cost (steps, questions), what came back (recovery), and what it was worth
    (EX from `episode grade`).  Runs that have not been graded show `-` in the EX column
    rather than a number that means something else.
    """
    rows: dict = {}
    for run_dir in run_dirs:
        grades = {}
        grades_path = run_dir / "grades.json"
        if grades_path.is_file():
            payload = json.loads(grades_path.read_text(encoding="utf-8"))
            grades = {item["task_id"]: bool(item.get("correct"))
                      for item in payload.get("results") or []}
        for record in records_of(run_dir):
            key = (record.get("scenario", "?"), record.get("dialect", "?"))
            row = rows.setdefault(key, {
                "episodes": 0, "steps": 0, "questions": 0, "recovered": 0,
                "oracle": 0, "graded": 0, "ex_pass": 0,
                "spend": 0.0, "budgeted": 0, "exhausted": 0,
                "input_tokens": 0, "output_tokens": 0, "usd": 0.0, "measured": 0,
                **{op: 0 for op in OPS}})
            row["episodes"] += 1
            block = record.get("tokens") or {}
            if block:
                row["measured"] += 1
                row["input_tokens"] += block.get("input_tokens", 0)
                row["output_tokens"] += block.get("output_tokens", 0)
                row["usd"] += block.get("cost_usd", 0.0)
            row["steps"] += record.get("steps", 0)
            asked = record.get("questions") or {}
            row["questions"] += asked.get("ask_user", 0) + asked.get("ask_selector", 0)
            row["recovered"] += record.get("recovered", 0)
            row["oracle"] += record.get("oracle_size", 0)
            budget = record.get("budget") or {}
            if budget:
                row["budgeted"] += 1
                row["spend"] += budget.get("spent", 0.0)
                row["exhausted"] += int(bool(budget.get("exhausted")))
            for entry in record.get("recovery") or []:
                if entry.get("op") in row:
                    row[entry["op"]] += 1
            task_id = record.get("task_id", "")
            if task_id in grades:
                row["graded"] += 1
                row["ex_pass"] += int(grades[task_id])
    if not rows:
        return "(no episode records found)\n"

    lines = ["| scenario | dialect | episodes | J | S | R | M | C | E | "
             "steps/ep | asks/ep | spend/ep | rec/10B | in/ep | out/ep | $/ep | "
             "recovery | EX |",
             "| --- | --- | --- | --- | --- | --- | --- | --- | --- | "
             "--- | --- | --- | --- | --- | --- | --- | --- | --- |"]
    total = {"episodes": 0, "steps": 0, "questions": 0, "recovered": 0, "oracle": 0,
             "graded": 0, "ex_pass": 0, "spend": 0.0, "budgeted": 0, "exhausted": 0,
             "input_tokens": 0, "output_tokens": 0, "usd": 0.0, "measured": 0,
             **{op: 0 for op in OPS}}
    for (scenario, dialect), row in sorted(rows.items()):
        lines.append(_summary_line(scenario, dialect, row))
        for key in total:
            total[key] += row[key]
    lines.append(_summary_line("**total**", "", total))
    return "\n".join(lines) + "\n"


def _summary_line(scenario: str, dialect: str, row: dict) -> str:
    episodes = row["episodes"] or 1
    recovery = (f"{row['recovered']}/{row['oracle']}"
                if row["oracle"] else "-")
    ex = (f"{row['ex_pass']}/{row['graded']} ({100 * row['ex_pass'] / row['graded']:.0f}%)"
          if row["graded"] else "-")
    spend = (f"{row['spend'] / row['budgeted']:.1f}" if row.get("budgeted") else "-")
    per_10 = (f"{10 * row['recovered'] / row['spend']:.1f}"
              if row.get("spend") else "-")
    # `-` and not 0 for a run built before token statistics existed: an unmeasured run
    # must not read as a free one.
    measured = row.get("measured") or 0
    tokens_in = f"{row['input_tokens'] / measured:,.0f}" if measured else "-"
    tokens_out = f"{row['output_tokens'] / measured:,.0f}" if measured else "-"
    usd = f"{row['usd'] / measured:.3f}" if measured else "-"
    return (f"| {scenario} | {dialect} | {row['episodes']} | "
            f"{row['jargon']} | {row['commonsense']} | {row['reasoning']} | "
            f"{row['mask']} | {row['contradiction']} | {row['env_contradiction']} | "
            f"{row['steps'] / episodes:.1f} | {row['questions'] / episodes:.1f} | "
            f"{spend} | {per_10} | {tokens_in} | {tokens_out} | {usd} | "
            f"{recovery} | {ex} |")
