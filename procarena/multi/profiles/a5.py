"""A5 -- Orchestration / Composition. The surface is the **prompt**.

A5 is the sub-scenario with no `.md` to perturb, and the reason is structural rather than
incidental: its material is `components.sql`, which is *environment* -- those procedures
already exist in the database and the task's preamble creates them.  Nothing about the
requirements lives in it.  The orchestration spec -- numbered steps, argument orders,
branch conditions, a strict comparison -- is the prompt, so the prompt is the surface.

Lifting that spec into a `runbook.md` first was rejected under design 2.1: the multi-turn
task would then differ from its single-turn parent in two ways, and the pair would stop
measuring information acquisition alone.

**Argument order is the scenario-specific mask.**  "Call `sp_part1` with arguments in this
order: ..." becomes "call `sp_part1` with the appropriate arguments".  The component's
signature is visible in `components.sql`, so the solver can see there are four parameters
and what they are called, and still cannot derive which of its own parameters goes where.
No tool knows intent; only the user does.
"""

from __future__ import annotations

from .. import units as U
from ..surfaces import PROMPT, Surface
from . import Counts, Profile, SiteRules
from . import sites


def extract(surface: Surface, task) -> list:
    """Blank-line blocks, falling back to sentences -- the same read A1's prompt gets.

    The orchestration spec used to be a numbered list and this was `instruction_units`.
    The T2/T4 registers make the prompt colloquial prose (T4 "forbids the shape as well",
    `single/prompts.py`), so there is no list left to read and every A5 record extracted
    zero units.  The steps are still there, still ordered, still each naming their
    components -- they are sentences now.

    The block that states the parameter list is excluded: names, types and order are the
    frozen surface of design 2.4, and a masked or jargonised sentence about them is a
    changed signature by another route.
    """
    if surface.name != PROMPT:
        return []
    return U.prose_units(surface, kind="step", exclude=U.PARAMETER_STATEMENT.search)


def _population(all_units, task) -> int:
    return U.count(all_units, "step") or 1


COMPONENTS = "components.sql"


def components_still_named(task, before: dict, after: dict, entries) -> str:
    """`checks: ["ex", "component_usage"]` is carried through, so the components must
    still be named somewhere the solver can see them.

    **Somewhere the solver can see them, not specifically in the prompt.**  This used to
    read the prompt alone, and that was right while the request spelled the component
    names out.  The T2/T4 registers stopped it doing so -- `single/recipes/a5.py` tells
    T3 to name business entities rather than internal identifiers, so a current prompt
    says "call the component or components that fit the path" and points at
    `components.sql`.  Measured on the delivered corpus, the prompt-only form failed on
    89 of 120 *unperturbed* tasks: it was rejecting the single-turn task, not the
    perturbation.

    Reading the shipped materials too is exact rather than lenient, because
    `components.sql` is in this profile's `frozen` tuple: P4 has already asserted it is
    byte-identical to the parent's, so a name found there is a name no perturbation can
    have taken away.
    """
    names = (task.grading or {}).get("components") or []
    visible = "\n".join([after.get(PROMPT, ""), after.get(COMPONENTS, "")])
    absent = [name for name in names if name not in visible]
    if absent:
        return (f"neither the prompt nor {COMPONENTS} names the component(s) "
                f"{', '.join(absent)}, which the grading criterion still requires the "
                f"candidate to call")
    return ""


def _profile(register: str, jargon: int, mask: int) -> Profile:
    return Profile(
        scenario="a5",
        surfaces=(PROMPT,),
        frozen=(COMPONENTS, "builtins.md"),
        register=register,
        extract=extract,
        counts=Counts(jargon=lambda units: jargon, mask=lambda units: mask,
                      contradiction=lambda units: 1, population=_population),
        jargon_kinds=("step",),
        mask_kinds=("step",),
        contradiction_kinds=("step",),
        sites=SiteRules(
            surface=PROMPT,
            label="the closing requirements",
        place="the requirements block that closes the prompt -- the short list of "
                  "cross-cutting rules after the numbered steps",
            locate=sites.after_line_matching(
                PROMPT, r"^\s*(?:#+\s*)?additional requirements.*$")),
        checks=(components_still_named,),
        notes="\n- The numbered steps are executed in order and each names the component "
              "procedures it calls. Never remove or rename a component procedure, and "
              "never change the order of the steps.",
    )


COMPOSE = _profile("orchestration specification", jargon=2, mask=2)
# `builtins.md` lists real built-in signatures the solver already knows, so masking one is
# not load-bearing and is not applied; the variant is perturbed in its prompt only, and its
# prompt is a third shorter with no call sites at all.
BUILTIN = _profile("orchestration specification", jargon=1, mask=1)


def for_variant(variant: str) -> Profile:
    return BUILTIN if variant == "builtin" else COMPOSE
