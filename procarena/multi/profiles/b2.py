"""B2 -- Performance Optimization. C2's shape: elide a region of the code; no jargon.

B2's specification is the slow procedure itself -- it is behaviourally the gold, and the
ticket says only that it is correct and too slow.  So the prompt has nothing to coin a
term for (C2's argument, design 6.9: a coined term would *invent* a requirement the
single-turn task does not have), and the artifact that carries the specification is code.

**Masking elides a region of the slow procedure** (`profiles/elision.py`): the source of a
legacy routine that came back with a section missing is an ordinary fact of maintenance
work, the solver must ask for the missing part before it can preserve the behaviour, and
the oracle returns it verbatim.  Load-bearing by construction -- the region holds at
least one DML statement -- and marked by nature.

**The contradiction is the ticket being wrong about the code.**  The ticket gains a note
stating one thing the procedure does with one value altered.  Truth is the code, which
the ticket itself names as the specification, so the conflict is decidable by reading --
and a solver that "fixes" the code to match the note fails EX.

Grading is untouched by either: `grading.performance.baseline_plsql` carries the slow
procedure's text, so the elided material never reaches the grader (single-turn design 4).
"""

from __future__ import annotations

from ..surfaces import PROMPT
from . import Counts, Profile, SiteRules, elision, sites

CURRENT = "current_procedure.sql"

extract = elision.extract(CURRENT)
mask = elision.mask(CURRENT, what="the current procedure")
elision_is_visible = elision.visible(CURRENT)


def _population(all_units, task) -> int:
    return 1


PROFILE = Profile(
    scenario="b2",
    surfaces=(CURRENT, PROMPT),
    frozen=(),
    register="performance ticket for a legacy procedure",
    extract=extract,
    counts=Counts(jargon=lambda units: 0, mask=lambda units: 1,
                  contradiction=lambda units: 1, population=_population),
    mask_kinds=("region",),
    contradiction_kinds=("region",),
    mask_surface=CURRENT,
    contradiction_surface=CURRENT,
    sites=SiteRules(
        surface=PROMPT,
        label="the analyst's note in the ticket",
        place="the performance ticket in the prompt, as a short note from whoever read "
              "the procedure about what it does -- placed with the other statements "
              "about the procedure, not at the very end",
        locate=sites.after_line_matching(
            PROMPT, r"^.*\b(?:specification|authoritative|functionally correct)\b.*$")),
    override={"mask": mask},
    checks=(elision_is_visible,),
    notes="\n- The note is written by someone who read the current procedure. It states "
          "one thing the procedure does -- a threshold, a literal, which rows a statement "
          "touches -- in one sentence, in the ticket's own register. It must not mention "
          "speed, efficiency or how the procedure should be rewritten.",
)
