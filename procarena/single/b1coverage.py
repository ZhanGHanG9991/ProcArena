"""Design open item 4: does a B1 change request cover every anchor -> gold difference?

B1 is the one judgment this design trusts a model with.  The anchor-to-gold delta is a
code diff and the ticket is prose, so there is no identity to check -- but there is a
usable proxy: **every literal and number the gold introduces and the anchor does not have
must appear somewhere in the ticket.**  A value the ticket never names is a value the
developer cannot write.

**Quoted identifiers are deliberately no longer required.**  They used to be, and under
the old rules that was right: the ticket named tables and columns, so a missing one was an
omission.  A ticket now describes the business and leaves the developer to find the tables
-- "the student's age", not `Student.Age` -- so requiring the spelling would fail every
well-written ticket by construction.  The asymmetry is the whole policy: an identifier can
be recovered from the schema and from the current procedure, and a threshold cannot be
recovered from anywhere.  Values stay checked; names stop.

The proxy is one-directional and deliberately so.  It catches omission, which is the
failure that makes a task unsolvable.  It cannot catch a change that reuses only tokens
the anchor already had -- a reordering, or a flipped comparison -- so a clean run here is
evidence, not proof, and the tickets are short enough to also read.
"""

from __future__ import annotations

import difflib
import json
import re
from dataclasses import dataclass, field
from pathlib import Path

from ..common.plsql import strip_noise


@dataclass
class Coverage:
    task_id: str
    introduced: int = 0
    diff_lines: int = 0
    ticket_chars: int = 0
    unmentioned: list[str] = field(default_factory=list)

    @property
    def ok(self) -> bool:
        return not self.unmentioned


def _tokens(sql: str) -> set[str]:
    """Text and numeric literals, tagged by kind. Identifiers are not values."""
    clean = strip_noise(sql)
    return (set(re.findall(r"'(?:''|[^'])*'", sql))
            | {f"#{number}" for number in re.findall(r"(?<![\w.])\d+(?![\w.])", clean)})


def _mentioned(item: str, ticket: str) -> bool:
    lowered = ticket.lower()
    if item.startswith("'"):
        return item.strip("'").lower() in lowered
    # No trailing-punctuation exclusion: in prose a number is routinely followed by a
    # full stop or a comma, and reading that as a non-mention is a false alarm.
    return re.search(rf"(?<![\w.]){re.escape(item[1:])}(?!\d)", ticket) is not None


def check(run_dir: Path) -> list[Coverage]:
    results = []
    for folder in sorted((run_dir / "tasks").glob("*_b1_*")):
        record = json.loads((folder / "task.json").read_text(encoding="utf-8"))
        anchor = (folder / "current_procedure.sql").read_text(encoding="utf-8")
        ticket = (folder / "change_request.md").read_text(encoding="utf-8")
        gold = record["gold_plsql"]

        introduced = _tokens(gold) - _tokens(anchor)
        diff = [line for line in difflib.unified_diff(
            anchor.split("\n"), gold.split("\n"), lineterm="", n=0)
            if line.startswith(("+", "-")) and not line.startswith(("+++", "---"))]

        results.append(Coverage(
            task_id=record["task_id"], introduced=len(introduced), diff_lines=len(diff),
            ticket_chars=len(ticket),
            unmentioned=sorted(item for item in introduced
                               if not _mentioned(item, ticket))))
    return results
