"""C1 -- SQL-to-Procedural Wrapping. Masking is mechanical; no jargon.

**No jargon, and this is a real conclusion rather than an omission.**  C1's material is a
*substitution table*.  Renaming `{PASS_THRESHOLD}` to `{K_ALPHA}` changes nothing the
solver must know, because the value travels with the name: it substitutes `60` either way.
The only version of jargon that would bite is one that also removes the value -- and that
is masking.  Jargon over a substitution table collapses into masking, so the recipe applies
masking and says so.

**Masking, in two forms, one of each per task** -- because they test different things:

1. Blank a constant's value.  The name and the description survive, so the solver knows
   precisely what to ask for.  Marked by nature.
2. Drop an `<argN> ->` line from the prompt's mapping.  Nothing in the schema or the
   database says which parameter is `<arg4>`; the mapping is a fact only the author holds,
   which is what makes it the right thing to withhold.

Both are field edits over a list the builder itself generated, so P2 is mechanical.
"""

from __future__ import annotations

import re

from ...common.edits import Edit
from .. import units as U
from ..oracle import Entry
from ..ops import Result
from ..surfaces import PROMPT, Surface
from . import Counts, Profile, SiteRules
from . import sites

CONSTANTS = "constants.md"
CORE = "core.sql"

_CONSTANT = re.compile(
    r"^- `\{(?P<name>[A-Z0-9_]+)\}`: (?P<description>.*?), value = (?P<value>.+)$", re.M)
_ARGMAP = re.compile(r"^(?P<name><arg\d+>) (?:->|=) (?P<param>\S+)\s*$", re.M)


def extract(surface: Surface, task) -> list:
    if surface.name == CONSTANTS:
        return U.list_items(surface, _CONSTANT, "constant")
    if surface.name == PROMPT:
        return U.list_items(surface, _ARGMAP, "argmap")
    return []


def _population(all_units, task) -> int:
    return U.count(all_units, "constant", "argmap") or 1


def mask(surfaces, units, count, fence, profile, ctx) -> Result:
    """One blanked constant value and one dropped mapping line. Zero model calls."""
    if count <= 0:
        return Result()
    from ..ops.common import select_spread

    edits, entries = [], []
    constants = fence.free(U.of_kind(units.get(CONSTANTS, []), "constant"),
                           lambda _: surfaces[CONSTANTS])
    argmap = fence.free(U.of_kind(units.get(PROMPT, []), "argmap"),
                        lambda _: surfaces[PROMPT])
    # One of each kind while both are available, then whichever remains: the two are not
    # interchangeable, so the split is deliberate rather than a rounding of `count`.
    wanted_constants = min(len(constants), (count + 1) // 2 if argmap else count)
    wanted_argmap = min(len(argmap), count - wanted_constants)
    if wanted_constants + wanted_argmap < count:
        return Result.drop("surface_too_small",
                           f"{len(constants)} constant(s) and {len(argmap)} mapping "
                           f"line(s) for y={count}")

    for unit in select_spread(constants, wanted_constants):
        surface = surfaces[CONSTANTS]
        original = unit.text(surface)
        value = unit.payload.get("value", "").strip()
        blanked = original[:original.rindex("value = ")] + "value = ?"
        edits.append(Edit(start=unit.span.start, end=unit.span.end, original=original,
                          replacement=blanked, surface=surface.name))
        entries.append(Entry(
            id="", op="mask",
            key=f"what value does the {{{unit.label}}} placeholder stand for?",
            aliases=[unit.label, f"{{{unit.label}}}",
                     f"the value of {unit.label}",
                     unit.payload.get("description", "")[:80]],
            answer=f"{{{unit.label}}} is {value}. "
                   f"{unit.payload.get('description', '').strip()}.",
            anchor={"file": surface.name, "section": unit.label, "stage": "mask",
                    "span": [unit.span.start, unit.span.end]},
            restores={"text": original, "unit": unit.id}))

    for unit in select_spread(argmap, wanted_argmap):
        surface = surfaces[PROMPT]
        start, end = unit.span.start, unit.span.end
        while end < len(surface.text) and surface.text[end] == "\n":
            end += 1
        original = surface.text[start:end]
        edit = Edit(start=start, end=end, original=original, replacement="",
                    surface=surface.name)
        if not surface.accepts(edit):
            return Result.drop("mask_not_removed",
                               f"the mapping line for {unit.label} sits in a frozen "
                               f"region of the prompt")
        edits.append(edit)
        entries.append(Entry(
            id="", op="mask",
            key=f"which procedure parameter does the {unit.label} placeholder in the "
                f"SQL core correspond to?",
            aliases=[unit.label, f"the mapping for {unit.label}",
                     "the placeholder mapping is incomplete"],
            answer=f"{unit.label} is {unit.payload.get('param', '')}.",
            anchor={"file": surface.name, "section": "placeholder mapping",
                    "stage": "mask", "span": [start, end]},
            restores={"text": original, "unit": unit.id}))

    return Result(edits=edits, entries=entries)


def core_intact(task, before: dict, after: dict, entries) -> str:
    """`substitute(core, bindings) == the gold body`, re-run -- C1's identity check."""
    if after.get(CORE) != before.get(CORE):
        return "the SQL core moved, and it is the artifact the substitution is exact over"
    return ""


PROFILE = Profile(
    scenario="c1",
    surfaces=(CONSTANTS, PROMPT),
    frozen=(CORE,),
    register="constant dictionary",
    extract=extract,
    counts=Counts(jargon=lambda units: 0, mask=lambda units: 2,
                  contradiction=lambda units: 1, population=_population),
    mask_kinds=("constant", "argmap"),
    contradiction_kinds=("constant",),
    mask_surface=CONSTANTS,
    contradiction_surface=CONSTANTS,
    sites=SiteRules(
        surface=CONSTANTS, mode="replace",
        label="the entry's own description",
        place="the dictionary entry itself: rewrite its description so that the "
              "description and the `value = ` field state different things",
        locate=sites.the_unit_itself()),
    override={"mask": mask},
    checks=(core_intact,),
    notes="\n- Every entry keeps its `- `{NAME}`: description, value = V` shape. The "
          "placeholder names are substituted into the SQL core literally, so a name is "
          "never changed.",
)
