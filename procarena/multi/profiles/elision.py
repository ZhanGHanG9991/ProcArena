"""Eliding a region of a procedure: the mechanical mask C2 and B2 share.

A legacy export that came back incomplete is an ordinary fact of migration work (C2) and
of maintenance work on a slow procedure whose source was half lost (B2).  The mechanics
are B4's: removal is a span chosen by `carve.regions` under the same size gate,
restoration is a splice, and `splice(elided, oracle_answer) == file` byte-exact is P4 for
both recipes.  Zero model calls (design 4).

The mask is *marked by nature* (design 10): a silent elision would be indistinguishable
from a source that simply has no such branch, and the solver would have nothing to ask
about.  `visible` asserts the marker appears exactly once.
"""

from __future__ import annotations

import re

from ...common.edits import Edit
from .. import units as U
from ..oracle import Entry
from ..ops import Result
from ..surfaces import Surface

ELISION = "-- <<< region omitted from the export >>>"

_DML = re.compile(r"\b(?:UPDATE|DELETE|INSERT)\b", re.I)


def extract(surface_name: str):
    """Regions of the named file that hold at least one DML statement."""
    def extractor(surface: Surface, task) -> list:
        if surface.name != surface_name:
            return []
        found = U.code_regions(surface, min_statements=1, max_share=0.6)
        return [unit for unit in found if _DML.search(unit.text(surface))]
    return extractor


def mask(surface_name: str, *, what: str):
    """The mask override: elide one region of `surface_name`.

    `what` names the procedure in the oracle's key -- "the source procedure" for C2,
    "the current procedure" for B2 -- so the dispatcher's keys read the way the solver's
    questions will.
    """
    def operator(surfaces, units, count, fence, profile, ctx) -> Result:
        if count <= 0:
            return Result()
        surface = surfaces[surface_name]
        candidates = [unit for unit in fence.free(units.get(surface_name, []),
                                                  lambda _: surface)
                      if unit.payload.get("statements", 0) >= 1]
        if not candidates:
            return Result.drop("surface_too_small",
                               f"no region of {surface_name} is large enough to elide")

        from ..ops.common import select_spread
        edits, entries = [], []
        for unit in select_spread(candidates, min(count, len(candidates))):
            original = unit.text(surface)
            indent = re.match(r"[ \t]*", original.splitlines()[-1] or "").group(0)
            edits.append(Edit(start=unit.span.start, end=unit.span.end, original=original,
                              replacement=f"\n{indent}{ELISION}\n{indent}",
                              surface=surface.name))
            entries.append(Entry(
                id="", op="mask",
                key=f"what did the omitted region of {what} ({unit.label}) contain?",
                aliases=["the omitted region", "the missing part of the export",
                         f"what {what} does in the elided section"],
                answer=original.strip(),
                anchor={"file": surface.name, "section": unit.label, "stage": "mask",
                        "span": [unit.span.start, unit.span.end]},
                restores={"text": original, "unit": unit.id}))
        return Result(edits=edits, entries=entries)
    return operator


def visible(surface_name: str):
    """The P4 check: the omission is marked exactly once."""
    def check(task, before: dict, after: dict, entries) -> str:
        if not any(entry.op == "mask" for entry in entries):
            return ""
        seen = after.get(surface_name, "").count(ELISION)
        if seen != 1:
            return f"the elision marker appears {seen} time(s); exactly one is expected"
        return ""
    return check
