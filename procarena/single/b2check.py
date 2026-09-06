"""Does a B2 task reject its own slow version and accept its gold?  (`single check-b2`)

The property that makes B2 a task rather than a copy exercise: handing the material back
unchanged must fail, and the reference must pass.  `single verify` establishes the second
half; this command establishes both, from the files, with the same grader the episodes
use -- so a run whose timing gap has closed on this machine is found before a solver is
charged for it.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import Path

from . import grading
from . import report as reporting


@dataclass
class Item:
    task_id: str
    baseline_failed: bool
    gold_passed: bool
    baseline_reason: str = ""
    gold_reason: str = ""
    metrics: dict = field(default_factory=dict)

    @property
    def ok(self) -> bool:
        return self.baseline_failed and self.gold_passed


def check(run_dir: Path, *, statement_timeout_ms: int = 30000) -> list[Item]:
    items = []
    for record in reporting.tasks(run_dir):
        if record.get("scenario") != "b2":
            continue
        spec = (record.get("grading") or {}).get("performance") or {}
        baseline = str(spec.get("baseline_plsql") or "")
        slow = grading.grade(record, baseline, {}, statement_timeout_ms=statement_timeout_ms)
        gold = grading.grade(record, record["gold_plsql"], {},
                             statement_timeout_ms=statement_timeout_ms)
        items.append(Item(record["task_id"], not slow.correct, gold.correct,
                          slow.reason, gold.reason,
                          {"baseline": slow.metrics, "gold": gold.metrics}))
    return items
