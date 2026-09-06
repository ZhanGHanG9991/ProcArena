"""A2 -- Document-Grounded. The reference case: all three operators, largest surface.

Jargon has a structure here it has nowhere else.  `T1_A2` mandates a rule *catalogue* --
`| **Name** | Definition |`, one rule per row -- and mandates that section 5 refer to those
rules **by name** rather than by value.  Coining a term is therefore replacing a *named,
defined* rule with a *named, undefined* one: rewrite the catalogue row so it no longer
defines anything, and rename every reference to it.  The corpus's own
`factored_definitions` / `separated_conditions_and_outcomes` difficulty features are what
make that land -- the solver reads "apply the R-tier gate" in step 4 and has nowhere to
look it up.
"""

from __future__ import annotations

import math
import re

from .. import units as U
from ..surfaces import Surface
from . import Counts, Profile, SiteRules
from . import sites

DOCUMENT = "design_document.md"
MASK_KINDS = ("rule", "step")

_SECTION = re.compile(r"^## (?P<n>\d+)\.\s*(?P<title>.+)$", re.M)
_CATALOGUE = re.compile(r"^## 4\..*$", re.M)
_PROCESSING = re.compile(r"^## 5\..*$", re.M)


def _section_span(surface: Surface, heading: re.Pattern):
    match = heading.search(surface.text)
    if not match:
        return None
    following = _SECTION.search(surface.text, match.end())
    from ...single.carve import Span
    return Span(match.start(), following.start() if following else len(surface.text))


def extract(surface: Surface, task) -> list:
    catalogue = _section_span(surface, _CATALOGUE)
    processing = _section_span(surface, _PROCESSING)
    found = U.blocks(surface, _SECTION, "section", label_group="title")
    if catalogue:
        found += U.table_rows(surface, "rule", within=catalogue)
    if processing:
        found += U.instruction_units(surface, top_only=True, kind="step",
                                     within=processing)
    return found


def _population(all_units, task) -> int:
    """A2's unit is the coverage inventory element -- what single-turn already counted."""
    inventory = (task.hidden or {}).get("coverage_inventory") or {}
    total = sum(len(value) for value in inventory.values() if isinstance(value, list))
    return total or U.count(all_units, "rule")


def by_inventory(candidates, surface, task):
    """Passages whose removal actually costs the document a coverage-inventory element.

    Design 6.1: A2's masking is driven by the inventory single-turn stored, and that is
    what makes it exact in both directions -- the inventory was the proof that an element
    was present, and inverted it is the proof that it is gone.  Asking the question
    directly, once per candidate, is cheaper than guessing at it: cut the passage out and
    see whether `missing_from` notices.
    """
    from ...single.recipes.a2 import missing_from

    inventory = (task.hidden or {}).get("coverage_inventory")
    if not inventory:
        return list(candidates)
    out = []
    for unit in candidates:
        without = surface.text[:unit.span.start] + surface.text[unit.span.end:]
        if missing_from(without, inventory):
            out.append(unit)
    return out


def _mask_count(units, task) -> int:
    """Three, or none where this document cannot lose an inventory element at all.

    `coverage_inverted` proves A2's masks load-bearing by an inventory element going
    missing from the whole document, and `by_inventory` looks for a passage whose removal
    does that.  Measured on the delivered corpus, 17 of 120 documents have no such
    passage -- they state each fact twice, in the section 4 catalogue *and* in the
    section 5 step that applies it, so removing either leaves the other readable, and for
    ten of them the value also appears in prose no unit covers.  On those documents no
    arrangement of masks is load-bearing, and the old behaviour was to mask anyway and
    lose the whole record at P4.

    Masking nothing is the better trade and it needs no new licence: `coverage_inverted`
    already passes a record with no mask entries, and every entry the other operators
    produce is load-bearing on its own terms.  The task ships with jargon, the knowledge
    kinds and its contradiction -- fewer questions to ask, none of them weaker.

    (A document in the first group -- repeated in units only -- could be masked by taking
    every occurrence together.  `ops/mask.py` selects one passage at a time, so that is a
    capability this does not have; six of the seven would fit inside `y = 3`.)
    """
    from ...single.recipes.a2 import missing_from

    inventory = (task.hidden or {}).get("coverage_inventory")
    if not inventory:
        return 3                       # nothing to invert against; the check abstains too
    # A file surface is its material, byte for byte, so the unit spans index this text.
    document = (task.materials or {}).get(DOCUMENT, "")
    if not document:
        return 3
    for unit in units:
        # Only the kinds masking can actually select.  Counting a `section` here would
        # find a candidate the operator will never reach for, and the record would fail
        # at P4 exactly as before.
        if unit.surface != DOCUMENT or unit.kind not in MASK_KINDS:
            continue
        without = document[:unit.span.start] + document[unit.span.end:]
        if missing_from(without, inventory):
            return 3
    return 0


def coverage_inverted(task, before: dict, after: dict, entries) -> str:
    """A2's own P4 check, run the other way round.

    Single-turn proved every inventory element was *present* in the document; masking is
    proved by the same function returning at least one element that is now absent.  It is
    what makes A2's mask entries `required` by construction rather than by assertion.
    """
    from ...single.recipes.a2 import missing_from

    inventory = (task.hidden or {}).get("coverage_inventory")
    if not inventory:
        return ""
    if not any(entry.op == "mask" for entry in entries):
        return ""
    gaps = missing_from(after.get(DOCUMENT, ""), inventory)
    if not gaps:
        return ("masking removed no coverage-inventory element, so nothing load-bearing "
                "left the document")
    return ""


def sections_intact(task, before: dict, after: dict, entries) -> str:
    """`T1_A2` mandates six sections, so all six have to still be there.

    Cheap, and it catches a whole class of span bug at once: an edit whose replacement
    silently joins two lines takes the following heading with it, and every downstream
    symptom of that -- a site that cannot be found, a section that stops being
    extractable -- is harder to read than this sentence.
    """
    was = _SECTION.findall(before.get(DOCUMENT, ""))
    now = _SECTION.findall(after.get(DOCUMENT, ""))
    if len(now) != len(was):
        missing = [title for _, title in was if (_, title) not in now]
        return (f"the document had {len(was)} sections and now has {len(now)}"
                + (f"; missing: {', '.join(missing)}" if missing else ""))
    return ""


PROFILE = Profile(
    scenario="a2",
    surfaces=(DOCUMENT,),
    frozen=(),
    register="design document",
    extract=extract,
    counts=Counts(
        jargon=lambda units: min(3, math.ceil(0.4 * U.count(units, "rule"))),
        mask=_mask_count,
        contradiction=lambda units: 1,
        population=_population),
    jargon_kinds=("rule",),
    mask_kinds=MASK_KINDS,
    contradiction_kinds=("rule",),
    rename_references=True,
    mask_preference=by_inventory,
    sites=SiteRules(surface=DOCUMENT,
                    label="section 5, the processing specification",
        place="the end of section 5, the processing specification, as a "
                          "further numbered step or a closing sentence in that section",
                    locate=sites.end_of_section(DOCUMENT, r"^## 5\..*$")),
    claims=(),
    checks=(sections_intact, coverage_inverted),
    notes="\n- Section 5 refers to the rules of section 4 by name. Keep every such "
          "reference readable: a rule that is renamed is renamed everywhere.",
)
