"""B3 -- Debugging / Fixing. The surface is the **report**, not the specification.

Single-turn 4 established that debugging needs the intended behaviour stated in full or
the benchmark grades a guess about intent, and multi-turn does not overturn that.  The
reason is not tradition:

* B3 already has three information channels -- the spec, the code, and the report -- and
  exactly one of them is *supposed* to be unreliable in the real world.  Perturbing the
  report puts the acquisition test where the scenario's own realism already puts it.
* With the spec masked *and* the code broken, a failing submission no longer tells us which
  channel failed.  B3's discrimination comes from the spec being solid ground.

**No jargon.** The report is 400 bytes, and the reporter's in-house name for a table is
decoded by reading the schema, which is free and truthful (design 1.1), so the entry would
fail design 5.2's `required` test.  B3's information deficit is about *what was observed*,
not about vocabulary, and the recipe says so rather than spending a term to look symmetrical.

The extractor is the one bespoke one, because the surface is three named facts rather than
a repeating structure -- and `recipes/b3.py:_report` writes all three in code, so the
headings are ours.
"""

from __future__ import annotations

import re

from ...single.carve import Span
from .. import units as U

from ..surfaces import Surface
from . import Counts, Profile, SiteRules
from . import sites

REPORT = "observed_behaviour.md"
BUGGY = "buggy_procedure.sql"
DIAGNOSTIC = "error.txt"

_FAILING_CALL = re.compile(
    r"^Running the calls below.*?```sql\n.*?\n```", re.M | re.S)
_AFFECTED = re.compile(
    r"^After that call the following table\(s\).*?(?=\n\n|\Z)", re.M | re.S)


def extract(surface: Surface, task) -> list:
    """B3's three reported facts. The one bespoke extractor of the nine.

    Bespoke because the surface is three named facts rather than a repeating structure,
    and cheap because `recipes/b3.py:_report` writes all three in code -- the headings are
    ours.  What is deliberately *not* a unit is the report's opening "the procedure does
    not compile" sentence: `error.txt` says the same thing in the server's own words, and
    a mask the solver can undo by opening another attached file is not a mask (design 4).
    The compile channel is withheld by masking `error.txt` itself.
    """
    if surface.name == DIAGNOSTIC:
        body = surface.text.strip()
        return ([U.Unit("fact:the compile diagnostic", surface.name,
                        Span(0, len(surface.text), "fact"), "fact",
                        "the compile diagnostic", {})] if body else [])
    if surface.name != REPORT:
        return []
    found = []
    for pattern, label in ((_FAILING_CALL, "the failing call"),
                           (_AFFECTED, "the affected tables")):
        match = pattern.search(surface.text)
        if match:
            found.append(U.Unit(f"fact:{label}", surface.name,
                                Span(*match.span(), "fact"), "fact", label, {}))
    return sorted(found, key=lambda unit: unit.span.start)


def _population(all_units, task) -> int:
    return U.count(all_units, "fact") or 1


def buggy_untouched(task, before: dict, after: dict, entries) -> str:
    """`buggy_procedure.sql`'s line numbering *is* the submission interface."""
    if after.get(BUGGY) != before.get(BUGGY):
        return "the defective procedure moved, and its line numbers are the diff anchors"
    return ""


PROFILE = Profile(
    scenario="b3",
    surfaces=(REPORT, DIAGNOSTIC),
    frozen=(BUGGY,),
    register="bug report",
    extract=extract,
    counts=Counts(jargon=lambda units: 0,
                  # Two of the three reported facts, which sounds near-total and is the
                  # point: the report collapses to "it's broken", which is the realistic
                  # floor for a bug report.  Never the last one, though -- a contradiction
                  # needs something the report still says.
                  mask=lambda units: min(2, max(1, U.count(units, "fact") - 1)),
                  contradiction=lambda units: 1, population=_population),
    mask_kinds=("fact",),
    mask_surfaces=(REPORT, DIAGNOSTIC),
    mask_mode="whole",
    contradiction_kinds=("fact",),
    contradiction_surface=REPORT,
    sites=SiteRules(surface=REPORT,
                    label="the closing line of the report",
        place="a closing line of the report, in the reporter's own register",
                    locate=sites.end_of_surface(REPORT)),
    checks=(buggy_untouched,),
    notes="\n- This is a bug report written by someone who ran the procedure, not a "
          "specification. Keep its register: short, concrete, and about what was observed."
          "\n- The server diagnostic is the one passage to shorten rather than delete: "
          "leave the bracketed SQLSTATE code and nothing else, which is what survives when "
          "a build log is truncated.",
)
