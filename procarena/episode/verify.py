"""Did this run produce episodes it claims to have produced?

The same question the other stages' `verify` commands ask of themselves, and as there, it
is answered by reading the emitted files rather than by trusting the summary that was
written next to them.  It does **not** grade -- `procarena episode grade` does that, and the
aggregate metric is neither and does not exist yet.
"""

from __future__ import annotations

import json
from pathlib import Path

from . import task as task_module


def verify(run_dir: Path, source_run: str, *, stage: str = "multi") -> list:
    verdicts = []
    for directory in sorted((run_dir / "tasks").iterdir()):
        if not directory.is_dir():
            continue
        verdicts.append(_one(directory, source_run, stage))
    return verdicts


def _token_problems(record: dict) -> list:
    """The arithmetic a `tokens` block has to satisfy to be worth reading.

    The cache split is the part worth checking rather than trusting: it is assembled from
    whichever fields a provider happened to send, so a provider that reports its cached
    tokens *disjointly* from its input would otherwise produce a block that silently
    double-counts or under-counts, and neither is visible in the total alone.
    """
    block = record.get("tokens")
    if not block:
        return []
    problems = []
    cached = block.get("cached_input_tokens", 0)
    written = block.get("cache_write_tokens", 0)
    total_in = block.get("input_tokens", 0)
    if cached + written > total_in:
        problems.append(f"cached {cached} + written {written} exceeds input {total_in}")
    if block.get("uncached_input_tokens", 0) != total_in - cached - written:
        problems.append("uncached_input_tokens does not complete the input split")
    whole = block.get("total") or {}
    harness = block.get("harness") or {}
    if whole:
        for key in ("input_tokens", "output_tokens"):
            if whole.get(key, 0) != block.get(key, 0) + harness.get(key, 0):
                problems.append(f"tokens.total.{key} is not solver + harness")
    if record.get("steps", 0) > 0 and block.get("turns", 0) < 1:
        problems.append("steps were taken but no solver turn was booked")
    return problems


def _one(directory: Path, source_run: str, stage: str = "multi") -> dict:
    task_id = directory.name
    problems = []
    record_path = directory / "episode.json"
    if not record_path.is_file():
        return {"task_id": task_id, "ok": False, "problems": ["no episode.json"]}
    record = json.loads(record_path.read_text(encoding="utf-8"))

    transcript = directory / "transcript.jsonl"
    if not transcript.is_file():
        problems.append("no transcript.jsonl")

    try:
        task = task_module.load(source_run, task_id, stage=stage)
    except Exception as error:  # noqa: BLE001
        return {"task_id": task_id, "ok": False,
                "problems": [f"task not resolvable: {error}"]}
    if stage == "multi" and task.parent is None:
        problems.append("single-turn parent is not resolvable")

    ids = {entry.id for entry in task.oracle}
    recorded = {item.get("id") for item in (record.get("recovery") or [])}
    if ids != recorded:
        problems.append(f"recovery covers {sorted(recorded)}, oracle is {sorted(ids)}")

    if record.get("submitted"):
        form = (task.grading or {}).get("submission", "procedure")
        name = "submission.json" if form == "diff" else "submission.txt"
        if not (directory / name).is_file():
            problems.append(f"submitted but {name} is missing")

    # Every entry marked recovered must have been recovered through a channel that can
    # recover one. A revealed_at with no `via` is a bookkeeping bug, and it would silently
    # inflate any recovery rate computed from this file.
    for item in record.get("recovery") or []:
        if (item.get("revealed_at") is None) != (item.get("via") is None):
            problems.append(f"{item.get('id')}: revealed_at and via disagree")

    if not record.get("termination"):
        problems.append("no termination reason")

    # Budget invariants, when the episode carried one.  Old records without the key are
    # simply unbudgeted, not broken.
    budget = record.get("budget")
    if budget:
        total = sum((budget.get("by_tool") or {}).values())
        if abs(total - budget.get("spent", 0.0)) > 1e-6:
            problems.append(f"budget spent {budget.get('spent')} != "
                            f"sum(by_tool) {round(total, 6)}")
        if bool(budget.get("exhausted")) != (
                budget.get("spent", 0.0) >= budget.get("limit", 0.0)):
            problems.append("budget exhausted flag disagrees with spent vs limit")
        if record.get("termination") == "budget" and not budget.get("exhausted"):
            problems.append("terminated on budget without an exhausted budget")

    # Token invariants, on the same terms: a record without the key predates token
    # statistics and is unmeasured rather than broken.
    problems.extend(_token_problems(record))

    return {"task_id": task_id, "ok": not problems, "problems": problems,
            "termination": record.get("termination", ""),
            "recovered": record.get("recovered", 0),
            "oracle_size": record.get("oracle_size", 0)}
