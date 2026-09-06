"""A1 -- Direct Intent. The prompt is the surface, and the general recipe applies to it.

A1's single-turn task is the well-rounded prompt with a mechanical footer (single-turn
design 4): there is no material, so the prompt is both spec-carrier and only artifact,
exactly as design 6 anticipated.  All three operators apply, the way they apply to B4's
prompt: jargon coins a term for a composite condition, masking removes one detail from a
stated requirement, and the contradiction restates one requirement wrongly in a closing
note.

**Units are the prompt's stated requirements** (`units.spec_blocks`): blank-line blocks,
with list items broken out -- the well-rounded prompt numbers its operations and bullets
its conditions, and a block is one thing a solver can be asked about.  The one block that
is *not* a unit is the statement of the parameter list: the signature is frozen (design
2.4), the footer's `sp(...)` is frozen by segmentation, and the prose that names the
parameters in the body is excluded here so that no operator can touch a parameter's name
or type.
"""

from __future__ import annotations

from .. import units as U
from ..surfaces import PROMPT, Surface
from . import Counts, Profile, SiteRules, sites


def extract(surface: Surface, task) -> list:
    """Blank-line blocks, falling back to sentences -- `units.prose_units`.

    A1 was the first prompt surface and this two-stage read was written here; A3, A5 and
    B1 need exactly the same one, so it now lives in `units.py` and this is a call.  The
    behaviour is unchanged: `minimum=6`, and the block that states the parameter list is
    excluded so that no operator can touch a parameter's name or type.
    """
    if surface.name != PROMPT:
        return []
    return U.prose_units(surface, kind="requirement",
                         exclude=U.PARAMETER_STATEMENT.search)


def _population(all_units, task) -> int:
    return U.count(all_units, "requirement") or 1


def _jargon(units) -> int:
    return 2 if U.count(units, "requirement") >= 8 else 1


PROFILE = Profile(
    scenario="a1",
    surfaces=(PROMPT,),
    frozen=(),
    register="requirement",
    extract=extract,
    counts=Counts(
        jargon=_jargon,
        # Two, but never more than the prompt has room for once jargon has taken its share
        # and the contradiction still needs a stated requirement to disagree with.
        mask=lambda units: max(1, min(2, U.count(units, "requirement") - _jargon(units) - 1)),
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
        # Before the mechanical footer `recipes/a1.py` appends -- the end of the
        # requirement proper.  The footer is ours, so its first words are a landmark.
        locate=sites.before_line_matching(
            PROMPT, r"^Implement this as an? .* stored procedure named `sp` with the "
                    r"parameter list exactly")),
    notes="\n- The parameter list -- names, types, order -- is frozen and must never be "
          "touched or restated differently. Tables and columns keep their names. The "
          "requirement is plain language; coined terms stand in for a condition or a "
          "rule, never for a table, a column or a parameter.",
)
