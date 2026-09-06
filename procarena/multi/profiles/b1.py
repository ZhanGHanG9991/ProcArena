"""B1 -- Functional Editing. All three operators are simultaneously natural.

A change request is the artifact in software that is *most often* jargon-laden, incomplete
and self-contradictory, so nothing has to be forced here.

Masking is the best prose surface in the corpus because the ticket is **positionally
phrased** (single-turn 4): "before the existing inactivation update in the `para_StuID < 10`
branch...".  Position and content are separable, so a mask can remove the magnitude while
keeping the site ("add an update that increases `Student.Age`" -- by how much?) or remove
the site while keeping the change.  Both are exactly what an underspecified ticket looks
like, and both are one question away from resolved.

The contradiction site is the summary line, which `T1_B1_CHANGE` mandates as the
ticket's first line: a summary that says "reduce the rating by 15" over a step that says 25
is the most ordinary contradiction in maintenance work.

**A step is a sentence, not a numbered item.**  `T1_B1_CHANGE` used to ask for "a summary
line, then the changes as a numbered list" and this extractor read the list; it now
requires "continuous prose, **not** a numbered list" (`single/prompts.py`), so the list
this file looked for stopped existing and every B1 record extracted zero units.  Nothing
above changes: the ticket is still positionally phrased -- "in the path taken when the
first argument is below 10, ..." -- so position and content are still separable and both
masks still read.  Only the cut between one change and the next moved from a marker to a
sentence boundary.
"""

from __future__ import annotations

import re

from .. import units as U
from ..surfaces import Surface
from . import Counts, Profile, SiteRules
from . import sites

TICKET = "change_request.md"
CURRENT = "current_procedure.sql"


# The ticket's mandated first line.  It is the contradiction's site, so it must not also
# be a unit: an operator that masked or jargonised the summary would leave the injected
# second summary sentence disagreeing with something no longer there.
_SUMMARY = re.compile(r"^\s*Summary\s*:", re.I)


def extract(surface: Surface, task) -> list:
    return (U.prose_units(surface, kind="step", exclude=_SUMMARY.match)
            if surface.name == TICKET else [])


def _population(all_units, task) -> int:
    return U.count(all_units, "step") or 1


def _jargon(units) -> int:
    return 2 if U.count(units, "step") >= 4 else 1


PROFILE = Profile(
    scenario="b1",
    surfaces=(TICKET,),
    frozen=(CURRENT,),
    register="maintenance ticket",
    extract=extract,
    counts=Counts(
        jargon=_jargon,
        # `2`, but never more than the ticket has room for: a three-step ticket that
        # spends every step on jargon and masking leaves the contradiction nothing true
        # and visible to disagree with.
        mask=lambda units: max(1, min(2, U.count(units, "step") - _jargon(units) - 1)),
        contradiction=lambda units: 1,
        population=_population),
    jargon_kinds=("step",),
    mask_kinds=("step",),
    contradiction_kinds=("step",),
    sites=SiteRules(surface=TICKET,
                    label="the summary line",
        place="immediately after the `Summary:` line that opens the ticket, "
                          "as a second summary sentence on its own line",
                    locate=sites.after_first_line(TICKET)),
    notes="\n- The ticket is read against the current procedure, which the developer also "
          "has. Describe positions the way the ticket already does -- \"in the branch that "
          "handles ...\" -- and never by line number.",
)
