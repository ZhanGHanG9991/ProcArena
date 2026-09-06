"""P2 -- information masking.

Removes the fact *and its place*, so nothing points at what is missing.  The skill under
test is **gap detection**: the solver has to notice that something the task needs was
never stated, which is a strictly harder thing to notice than an unfamiliar word.

Runs second: after jargon, so it can be forbidden from removing a coined term's only
occurrence (design 2.5), and before contradiction, so a contradiction always has something
visible to contradict.

Masking is also the operator that can tell an unrecorded lie, and design 2.3 is enforced
here: the single-turn prompts contain completeness claims -- "the attached set of worked
examples is exhaustive", "the slot dictionary defines every slot" -- that a mask makes
untrue.  A claim the profile declares is retracted as part of the same edit and recorded
on the same entry, because a solver punished for trusting the prompt is the one behaviour
this benchmark least wants to punish.
"""

from __future__ import annotations

import re

from ...common.ask import ask
from ...common.edits import Edit
from .. import prompts
from ..oracle import Entry
from ..surfaces import Loaded
from . import Ctx, Fence, Result
from .common import (keep_indent, literals, parse_items, select_spread,
                     text_of)

_MARKING = {
    "silent": ".",
    "marked": ", except that you may leave a single `...` where the detail stood",
}


def run(surfaces: Loaded, units: dict, count: int, fence: Fence, profile,
        ctx: Ctx) -> Result:
    if count <= 0:
        return Result()

    names = [name for name in
             (profile.mask_surfaces or (profile.mask_surface or profile.surfaces[0],))
             if name in surfaces]
    if not names:
        return Result.drop("no_surface",
                           f"none of {profile.mask_surfaces or profile.mask_surface} is "
                           f"among this task's materials")

    pool = [unit for name in names for unit in units.get(name, [])
            if unit.kind in profile.mask_kinds]
    candidates = fence.free(pool, lambda name: surfaces[name], protect_terms=True)
    prefer = profile.mask_preference or _prefer_unique
    preferred = [unit for name in names
                 for unit in prefer([item for item in candidates
                                     if item.surface == name],
                                    surfaces[name], ctx.task)]
    # Only *prefer*: a preference that cannot supply the whole count is not a constraint,
    # and dropping a record over it would trade a good mask for no mask at all.  But a
    # shortfall used to discard the preference wholesale, and A2's P4 check then failed
    # for want of the one inventory-costing mask the preference had actually found -- so
    # take everything the preference offers first, and fill the remainder from the rest.
    if len(preferred) >= count:
        chosen = select_spread(preferred, count)
    else:
        rest = [unit for unit in candidates if unit not in preferred]
        chosen = preferred + select_spread(rest, count - len(preferred))
    if len(chosen) < count:
        return Result.drop("surface_too_small",
                           f"{len(candidates)} maskable unit(s) for y={count}")

    handles = {f"U{index + 1}": unit for index, unit in enumerate(chosen)}
    prompt = prompts.MASK.format(
        register=profile.register, count=count,
        surface="\n\n".join(prompts.surface_block(surfaces[name].name,
                                                   surfaces[name].text)
                             for name in names),
        passages=prompts.passages([(key, unit.text(surfaces[unit.surface]))
                                   for key, unit in handles.items()]),
        how=(prompts.MASK_WHOLE if profile.mask_mode == "whole"
             else prompts.MASK_DETAIL),
        marking=_MARKING.get(ctx.config.mask_marking, _MARKING["silent"]),
        protected=fence.describe(),
        notes=profile.notes, feedback=ctx.feedback, JSON=prompts._JSON)

    parsed = ask(ctx.client, ctx.journal, prompt, ("masks",), stage="p2",
                 label=f"p2.{profile.scenario}.mask", effort=ctx.config.p2_effort,
                 units=len(chosen))
    items, problem = parse_items(parsed.data, "masks", set(handles))
    if problem:
        return Result.drop("mask_not_removed", problem)

    edits, entries = [], []
    for item in items:
        unit = handles[str(item["unit"]).strip()]
        surface = surfaces[unit.surface]
        replacement = keep_indent(text_of(item.get("replacement")),
                                  unit.text(surface))
        answer = text_of(item.get("answer")).strip()
        original = unit.text(surface)

        if not answer:
            return Result.drop("mask_not_removed",
                               f"passage {unit.id} came back with no answer, so nothing "
                               f"was recorded as removed")
        if replacement.strip() == original.strip():
            return Result.drop("mask_not_removed",
                               f"the replacement for {unit.id} is the passage unchanged")
        # What counts as "something was removed" depends on what a passage is.
        #
        # A dictionary entry -- a catalogue rule, a constant -- *is* one value, and
        # "shorter" is the wrong measure of it: `| **A10 upper bound** | 10 |` becoming
        # `| **A10 upper bound** | As required. |` is longer and has still lost the fact.
        # There, the value has to go.
        #
        # A numbered step states several things, and design 6.5 is explicit that masking
        # one of them may remove the *site* rather than the value -- "reduce the rating by
        # 15" with the branch it applies in taken away is a legitimate mask that leaves
        # every literal in place.  There, either kind of evidence will do: a value the
        # passage stated is gone, or the passage really got smaller.
        #
        # It has to be *either*, and requiring both is what a length test alone amounts
        # to.  A prose requirement masked by restating it vaguely -- "set the flag to
        # 'DEFAULT'" becoming "set the flag to the value the specification requires" --
        # has lost the fact and gained characters, and on the delivered corpus that shape
        # was the single largest source of drops.  Implementation 13.4 already settled the
        # principle for the mirror case: decide what is decidable, and length is a proxy
        # for removal, not the thing itself.
        definition = unit.payload.get("definition")
        if definition is not None:
            carried = literals(definition)
            if carried and not (carried - literals(replacement)):
                return Result.drop(
                    "mask_not_removed",
                    f"the replacement for {unit.id} still states "
                    f"{', '.join(sorted(carried)[:4])}, so nothing was removed")
        else:
            stated = literals(original)
            lost_a_value = bool(stated - literals(replacement))
            if not lost_a_value and len(replacement) >= len(original):
                return Result.drop(
                    "mask_not_removed",
                    f"the replacement for {unit.id} still states everything the passage "
                    f"stated ({', '.join(sorted(stated)[:4]) or 'no values'}) and is no "
                    f"shorter, so nothing was removed")
        for term in fence.terms:
            if term.lower() in original.lower() and term.lower() not in replacement.lower():
                return Result.drop("mask_not_removed",
                                   f"masking {unit.id} would remove the only use of the "
                                   f"coined term {term!r}")

        start, end = unit.span.start, unit.span.end
        if not replacement.strip():
            # A whole passage removed: swallow the blank line it leaves behind, so the
            # document reads as if the passage was never written rather than as if
            # something had been cut out of it.
            replacement = ""
            while end < len(surface.text) and surface.text[end] == "\n":
                end += 1
        edit = Edit(start=start, end=end, original=surface.text[start:end],
                    replacement=replacement, surface=surface.name)
        if not surface.accepts(edit):
            return Result.drop("frozen_artifact_modified",
                               f"the passage {unit.id} sits outside the region "
                               f"{surface.name} allows to be edited")
        edits.append(edit)
        entries.append(Entry(
            id="", op="mask",
            key=str(item.get("key") or f"what does {unit.label} require?").strip(),
            aliases=[str(alias).strip() for alias in (item.get("aliases") or [])
                     if str(alias).strip()],
            answer=answer,
            anchor={"file": surface.name, "section": unit.label, "stage": "mask",
                    "span": [unit.span.start, unit.span.end]},
            restores={"text": original, "unit": unit.id}))

    claim_edits, problem = retract_claims(surfaces, profile, entries)
    if problem:
        return Result.drop("claim_not_retracted", problem)
    return Result(edits=edits + claim_edits, entries=entries)


# What a passage "states": quoted strings, bare numbers, backticked code spans, and
# identifier-shaped words.  Wider than `literals`, because this is asking what a reader
# could still read off the document rather than what a postcondition must forbid.
_VALUE = re.compile(r"'(?:''|[^'])*'|`[^`]+`|(?<![\w.])\d+(?:\.\d+)?(?![\w.])"
                    r"|\b\w+_\w+\b")


def _prefer_unique(candidates, surface, task):  # noqa: D401 - see the docstring
    """Passages that state something the document states nowhere else.

    A2's rule catalogue can run to forty near-identical rows, and masking one of nine
    phase markers removes nothing: the same literal is two rows away, and a solver reads
    it off the pattern rather than asking.  Preferring passages whose values are unique in
    the surface is what makes the mask load-bearing -- it is the selection-time form of
    the same question P4 asks afterwards.
    """
    out = []
    for unit in candidates:
        body = unit.payload.get("definition") or unit.text(surface)
        values = {match.group(0) for match in _VALUE.finditer(body)}
        if not values:
            continue
        elsewhere = surface.text[:unit.span.start] + surface.text[unit.span.end:]
        if any(value not in elsewhere for value in values):
            out.append(unit)
    return out


def retract_claims(surfaces: Loaded, profile, entries: list[Entry]) -> tuple[list, str]:
    """Design 2.3: a completeness claim a mask falsified is removed with it.

    Recorded on the *first* mask entry rather than on all of them, because the claim is
    one sentence and reverting it twice is not a thing an invertible edit log can express.
    """
    if not profile.claims or not entries:
        return [], ""
    out = []
    for claim in profile.claims:
        if claim.surface not in surfaces:
            continue
        surface = surfaces[claim.surface]
        hits = list(re.finditer(claim.pattern, surface.text, re.I))
        if not hits:
            continue                      # already retracted, or worded differently
        if len(hits) > 1:
            return [], (f"the completeness claim /{claim.pattern}/ matches "
                        f"{len(hits)} times in {claim.surface}, so retracting it is "
                        f"ambiguous")
        match = hits[0]
        start, end = (sentence_around(surface.text, *match.span())
                      if claim.scope == "sentence" else match.span())
        replacement = ("" if claim.scope == "sentence"
                       else match.expand(claim.replacement))
        # Swallow the space a deleted sentence leaves behind, so the retraction reads as a
        # sentence never written rather than as a sentence cut out.
        if not replacement:
            while end < len(surface.text) and surface.text[end] in " \n":
                end += 1
                if surface.text[end - 1] == "\n" and surface.text[end:end + 1] != "\n":
                    break
            if end >= len(surface.text) or surface.text[end - 1:end] != "\n":
                while start > 0 and surface.text[start - 1] == " ":
                    start -= 1
        # The swallow must not lap into a frozen span.  A4's claim is the last editable
        # sentence, one space before the frozen submission instruction, and an edit that
        # eats that space is rejected wholesale -- so the whole record used to drop over
        # one byte of whitespace.  Clamp to the editable region the claim itself sits in.
        holder = next((span for span in surface.editable
                       if span.start <= match.start() and match.end() <= span.end), None)
        if holder is not None:
            start, end = max(start, holder.start), min(end, holder.end)
        edit = Edit(start=start, end=end, original=surface.text[start:end],
                    replacement=replacement, surface=surface.name)
        if not surface.accepts(edit):
            return [], (f"the completeness claim in {claim.surface} sits inside a frozen "
                        f"region")
        out.append(edit)
        entries[0].retracted_claim = surface.text[start:end]
    return out, ""


_TERMINATOR = re.compile(r"[.!?](?=\s+[A-Z(`\"'])|[.!?](?=\s*\n)|[.!?]\s*\Z")


def sentence_around(text: str, start: int, end: int) -> tuple[int, int]:
    """The smallest sentence containing `[start, end)`.

    A full stop ends a sentence when what follows it is whitespace and then a capital, a
    quote or a newline.  The full stop in `examples.md` is followed by a lowercase letter
    and so is not one, which is the whole reason this is code and not a regex.
    """
    left = 0
    for match in _TERMINATOR.finditer(text, 0, start):
        left = match.end()
    right = len(text)
    for match in _TERMINATOR.finditer(text, max(end - 1, 0)):
        right = match.end()
        break
    while left < start and text[left] in " \n\t":
        left += 1
    return left, right


def verify(artifacts: dict, entries, task) -> str:
    """Design 4's P4 postcondition for M: the masked fact is gone from *every* artifact."""
    for entry in entries:
        if entry.op != "mask":
            continue
        removed = entry.restores.get("text", "").strip()
        if not removed:
            continue
        for name, text in artifacts.items():
            if removed in text:
                return (f"{entry.id}: the passage it masked is still present in {name}")
    return ""
