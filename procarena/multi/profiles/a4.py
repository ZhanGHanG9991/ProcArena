"""A4 -- Template Instantiation. `template.sql` is frozen; `slots.md` is the surface.

Two things are particular to A4.

**One coined term, several slots.** The value of jargon here is *reuse*: a semantic that
recurs across slot entries -- the match condition, the counter bump, the empty-match guard
-- coined once and used in each of them makes a single question pay off more than once,
which is the behaviour worth rewarding.  So x counts *terms*, not sites, and `shared_term`
is what turns one term into several edits.

**Masking deletes whole slot entries.** A slot is atomic, perfectly keyed ("what does
{SLOT_5} require?"), and totally blocking -- the template cannot be filled without it.  The
answer is the single-turn entry verbatim: the description, never the binding, so the oracle
restores the information the single-turn solver had and not the code it had to write.
"""

from __future__ import annotations

import math
import re

from .. import units as U
from ..surfaces import Surface
from . import Claim, Counts, Profile, SiteRules
from . import sites

SLOTS = "slots.md"
TEMPLATE = "template.sql"

_SLOT = re.compile(r"^### \{(?P<name>SLOT_\d+)\}\s*$", re.M)


def extract(surface: Surface, task) -> list:
    if surface.name != SLOTS:
        return []
    return U.blocks(surface, _SLOT, "slot", label_group="name")


def _population(all_units, task) -> int:
    return U.count(all_units, "slot") or 1


def template_intact(task, before: dict, after: dict, entries) -> str:
    """`substitute(template, bindings) == gold`, re-run -- A4's own identity check."""
    from ...single.carve import normalize, substitute

    bindings = (task.hidden or {}).get("bindings")
    template = after.get(TEMPLATE)
    if not bindings or template is None:
        return ""
    if normalize(substitute(template, bindings)) != normalize(task.gold_plsql):
        return "the template no longer substitutes back to the gold"
    return ""


PROFILE = Profile(
    scenario="a4",
    surfaces=(SLOTS,),
    frozen=(TEMPLATE,),
    register="slot dictionary",
    extract=extract,
    counts=Counts(
        jargon=lambda units: 1,
        mask=lambda units: min(2, math.floor(0.3 * U.count(units, "slot"))) or 1,
        contradiction=lambda units: 1,
        population=_population),
    jargon_kinds=("slot",),
    mask_kinds=("slot",),
    contradiction_kinds=("slot",),
    shared_term=True,
    # The shared-term machinery (one semantic across several slots, reference renaming)
    # is jargon-specific, so the knowledge budget here is not split across kinds.
    knowledge_kinds=("jargon",),
    mask_mode="whole",
    jargon_sites=lambda units: min(3, max(2, U.count(units, "slot") // 3)),
    sites=SiteRules(surface=SLOTS,
                    label="the closing note",
                    heading="### Note",
                    place="a closing note at the end of the dictionary, under its own "
                          "`### Note` heading, in the same register as the slot entries. "
                          "It must name the slot it is about in its first clause -- a "
                          "note that only describes a condition reads as a continuation "
                          "of whichever entry it happens to follow",
                    locate=sites.end_of_surface(SLOTS)),
    claims=(Claim(surface="prompt", pattern=r"\bdefines every slot\b"),),
    checks=(template_intact,),
    notes="\n- A slot entry is the only place the developer learns what belongs in that "
          "slot. Keep each entry's `### {SLOT_n}` heading and its `Kind:` line exactly as "
          "they are; only the description may change."
          "\n- A removed slot entry takes its `### {SLOT_n}` heading with it: the "
          "dictionary must not mention that slot at all. The template still contains the "
          "slot, so the developer can see it exists and has nothing to fill it from.",
)
