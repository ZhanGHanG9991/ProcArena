"""A3 -- Specification / Example-Grounded. The surface is the **prompt**.

A3 was designed around a suite of worked examples: masking deleted whole `## Example k`
sections until an outcome class lost its coverage, and the contradiction doctored the
starting-state excerpt so it disagreed with a before-value a retained example quoted.
Both were mechanical, both cost zero model calls, and both are gone -- because the thing
they read is gone.

`single/recipes/a3.py` no longer generates examples.  Its own docstring records why: ten
A3 tasks cost 2,126 seconds of which 2,123 were the generation loop and 4 were the
database, and under the current contract the request already states the requirement in
full, so a delta reading "101 row(s) changed" narrows nothing.  What `examples.md` holds
now is derived from the gold's header in code -- the call shape, by position and type.

That file is therefore **environment, not specification**, in exactly the sense
`profiles/a5.py` gives the word: it tells the developer how to invoke the procedure, and
nothing about what it must do.  Every requirement lives in the prompt, so the prompt is
the surface and the general recipe applies to it, as it does for A1 and B4.  `examples.md`
is frozen: it is a pure function of the gold, and a perturbed call shape is a broken task
rather than a harder one.

**A3 and A1 are now the same mechanism.** The pair still differs where it always did, in
the single-turn task: A3 attaches a calling convention and A1 does not. That is a smaller
difference than the design imagined, and it is recorded here rather than papered over --
restoring a real distinction means restoring worked examples upstream, which is a
single-turn decision with a measured cost attached to it.
"""

from __future__ import annotations

from .. import units as U
from ..surfaces import PROMPT, Surface
from . import Counts, Profile, SiteRules
from . import sites

EXAMPLES = "examples.md"


def extract(surface: Surface, task) -> list:
    """The prompt's stated requirements -- `units.prose_units`, as A1 reads its own."""
    if surface.name != PROMPT:
        return []
    return U.prose_units(surface, kind="requirement",
                         exclude=U.PARAMETER_STATEMENT.search)


def _population(all_units, task) -> int:
    return U.count(all_units, "requirement") or 1


def _jargon(units) -> int:
    return 2 if U.count(units, "requirement") >= 8 else 1


PROFILE = Profile(
    scenario="a3",
    surfaces=(PROMPT,),
    # A pure function of the gold's signature.  P4 asserts it byte-identical.
    frozen=(EXAMPLES,),
    register="requirement",
    extract=extract,
    counts=Counts(
        jargon=_jargon,
        mask=lambda units: max(1, min(2, U.count(units, "requirement")
                                      - _jargon(units) - 1)),
        contradiction=lambda units: 1,
        population=_population),
    jargon_kinds=("requirement",),
    mask_kinds=("requirement",),
    contradiction_kinds=("requirement",),
    jargon_surface=PROMPT,
    mask_surface=PROMPT,
    contradiction_surface=PROMPT,
    sites=SiteRules(
        surface=PROMPT,
        label="the closing note",
        place="a closing note after the requirements -- a short reminder restating one "
              "requirement, as the author of the specification might add at the end",
        # `end_of_editable`, never `end_of_surface`: A3's submission instruction sits at
        # the *end* of the prompt in most tasks and is frozen by segmentation, so
        # `len(text)` is inside a frozen span.  Measured on the filtered corpus: 91 of
        # 118 segmentable A3 prompts end that way.
        locate=sites.end_of_editable(PROMPT)),
    notes="\n- The parameter list -- names, types, order -- is frozen and must never be "
          "touched or restated differently, and `examples.md` states it too. Tables and "
          "columns keep their names. Coined terms stand in for a condition or a rule, "
          "never for a table, a column or a parameter.",
)
