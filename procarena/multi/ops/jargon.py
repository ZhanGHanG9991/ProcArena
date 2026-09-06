"""P1 -- jargon injection.

Keeps the fact's *place* in the specification and replaces its *content* with a coined
term, so the solver sees an unfamiliar word used as if it were understood.  The skill
under test is **targeted questioning**: unlike a mask, this leaves a pointer.

Runs first, on purpose: it must see the document at full information, before masking has
taken anything away.
"""

from __future__ import annotations

from ...common.ask import ask
from ...common.edits import Edit
from .. import prompts
from ..oracle import Entry
from ..surfaces import Loaded
from . import Ctx, Fence, Result
from .common import (edit_for, hideable, identifiers, keep_indent, literals,
                     occurrences, parse_items, select_spread, term_is_usable, text_of)


def run(surfaces: Loaded, units: dict, count: int, fence: Fence, profile,
        ctx: Ctx) -> Result:
    if count <= 0:
        return Result()

    name = profile.jargon_surface or profile.surfaces[0]
    if name not in surfaces:
        return Result.drop("no_surface", f"{name} is not among this task's materials")
    surface = surfaces[name]

    candidates = [unit for unit in
                  fence.free([unit for unit in units.get(name, [])
                              if unit.kind in profile.jargon_kinds], lambda _: surface)
                  if hideable(unit, surface)]
    # x counts *terms*, not sites.  Where a profile sets `shared_term`, one coined
    # semantic is used across several passages, because reuse is what makes a single
    # question pay off more than once (design 6.3, A4).
    sites = count
    if profile.shared_term and profile.jargon_sites:
        sites = min(len(candidates), max(count, profile.jargon_sites(candidates)))
    chosen = select_spread(candidates, sites)
    if len(chosen) < min(count, sites):
        return Result.drop("surface_too_small",
                           f"{len(candidates)} unit(s) of kind "
                           f"{'/'.join(profile.jargon_kinds)} for x={count}")

    handles = {f"U{index + 1}": unit for index, unit in enumerate(chosen)}
    ctx.profile_register = profile.register
    prompt = prompts.JARGON.format(
        register=profile.register, count=count,
        surface=prompts.surface_block(surface.name, surface.text),
        passages=prompts.passages([(key, unit.text(surface))
                                   for key, unit in handles.items()]),
        notes=profile.notes + (_SHARED if profile.shared_term else ""),
        feedback=ctx.feedback, JSON=prompts._JSON)

    parsed = ask(ctx.client, ctx.journal, prompt, ("terms",), stage="p1",
                 label=f"p1.{profile.scenario}.jargon", effort=ctx.config.p1_effort,
                 units=len(chosen))
    items, problem = parse_items(parsed.data, "terms", set(handles))
    if problem:
        return Result.drop("jargon_term_leaks", problem)

    if profile.shared_term:
        coined = {str(item.get("term", "")).strip().lower() for item in items}
        if len(coined) != count:
            return Result.drop(
                "jargon_term_leaks",
                f"{len(coined)} distinct term(s) came back where x={count} was asked "
                f"for; the point of this document is one semantic reused across passages")

    edits, entries = [], []
    for item in items:
        unit = handles[str(item["unit"]).strip()]
        term = str(item.get("term", "")).strip()
        original = unit.text(surface)
        replacement = keep_indent(text_of(item.get("replacement")), original)
        answer = text_of(item.get("answer"))

        problem = term_is_usable(term, ctx.task, [surface.text])
        if problem:
            return Result.drop("jargon_term_leaks", problem)
        if not replacement.strip() or not answer.strip():
            return Result.drop("jargon_term_leaks",
                               f"passage {unit.id} came back with an empty "
                               f"replacement or explanation")
        if term.lower() not in replacement.lower():
            return Result.drop("jargon_term_leaks",
                               f"the rewritten passage for {unit.id} never uses "
                               f"{term!r}")
        if original.strip() and original.strip() in replacement:
            return Result.drop("jargon_term_leaks",
                               f"the rewritten passage for {unit.id} still contains the "
                               f"passage it was supposed to replace")
        # The check that decides whether a term hid anything: a fact is made of its
        # values, so a coined term that leaves them all in place is decoration sitting
        # next to the answer.  How strict that is depends on what a passage is.  A rule
        # catalogue row *is* one fact, and none of its values may survive.  A numbered
        # step states several, and a term stands in for one of them -- demanding that a
        # step lose every literal would be demanding that jargon do masking's job.
        # Values that are part of the unit's own name are exempt either way: the name has
        # to survive for the reference to stay readable, and a rule called "A10 upper
        # bound" cannot hide the 10 from its own label.
        definition = unit.payload.get("definition")
        one_fact = definition is not None
        body = definition if one_fact else original
        # Orientation is not the fact.  The prompt tells the model to leave the names of
        # tables, columns and parameters exactly as they are so the passage still says
        # *where* the rule applies, so those names surviving is the design working rather
        # than the term failing.
        known = identifiers(ctx.task)
        carried = {value for value in literals(body)
                   if value not in unit.label
                   and value.strip("`'").lower() not in known}
        surviving = sorted(value for value in carried if value in replacement)
        if one_fact and len(body.strip()) >= 12 and body.strip() in replacement:
            return Result.drop("jargon_term_leaks",
                               f"the rewritten passage for {unit.id} still states the "
                               f"definition it was supposed to replace")
        if carried and one_fact and surviving:
            return Result.drop(
                "jargon_term_leaks",
                f"the rewritten passage for {unit.id} still states "
                f"{', '.join(surviving[:4])}, so {term!r} hides nothing")
        if carried and not one_fact and len(surviving) == len(carried):
            return Result.drop(
                "jargon_term_leaks",
                f"the rewritten passage for {unit.id} still states every value it did "
                f"before ({', '.join(surviving[:4])}), so {term!r} hides nothing")

        edits.append(edit_for(surface, unit, replacement))
        entries.append(Entry(
            id="", op="jargon", term=term,
            key=str(item.get("key") or f"what does {term} mean?").strip(),
            aliases=[term] + [str(alias).strip()
                              for alias in (item.get("aliases") or [])
                              if str(alias).strip()],
            answer=answer,
            anchor={"file": surface.name, "section": unit.label, "stage": "jargon",
                    "span": [unit.span.start, unit.span.end]},
            restores={"text": original, "unit": unit.id}))

    # A2's rule catalogue names its rules and section 5 refers to them by name.  Renaming
    # every remaining reference is what turns "a rule with no definition" into "a term
    # used as if understood", and it is mechanical: the label is an exact string the
    # builder itself put in both places.
    if profile.shared_term:
        # One fact, several places: one oracle entry, several edits.  Reverting is driven
        # by the edit log, so collapsing the entries loses nothing P4 needs.
        entries = _collapse(entries)

    if profile.rename_references:
        edits += _rename(surface, chosen, entries, edits)

    if not edits:
        return Result.drop("surface_too_small", "no jargon edit could be made")

    if ctx.config.jargon_guess_gate:
        transparent = _guessable(surface, edits, entries, ctx)
        if transparent:
            return Result.drop("jargon_transparent", transparent)
    return Result(edits=edits, entries=entries)


def _guessable(surface, edits, entries, ctx) -> str:
    """Design 4.1's optional probe: can a cheap model decode the term from context alone?

    Empirical because the property is not mechanical -- "the solver does not already know
    this word and cannot work it out" cannot be asserted, only tested.  One Flash call
    against the *perturbed* document and nothing else, and a term is transparent when the
    guess names a value the oracle's own answer names.  This catches a coinage that
    defines itself; it does not catch a term a stronger solver happens to know from
    pre-training, and design 12 item 4 says so.
    """
    from ...common.edits import apply as apply_edits

    perturbed = apply_edits(surface.text, list(edits))
    parsed = ask(ctx.client, ctx.journal,
                 prompts.GUESS.format(
                     register=ctx.profile_register,
                     surface=prompts.surface_block(surface.name, perturbed),
                     terms="\n".join(f"- {entry.term}" for entry in entries),
                     JSON=prompts._JSON),
                 ("guesses",), stage="p1", label="p1.jargon.guess_gate",
                 effort="low", model=ctx.config.screen_model)
    guesses = {str(item.get("term", "")).lower(): text_of(item.get("meaning"))
               for item in (parsed.data.get("guesses") or [])
               if isinstance(item, dict)}
    for entry in entries:
        guess = guesses.get(entry.term.lower(), "")
        if not guess or guess.strip().lower().startswith("unknown"):
            continue
        shared = sorted(literals(entry.answer) & literals(guess))
        if shared:
            return (f"a cheap model decoded {entry.term!r} from the document alone -- it "
                    f"named {', '.join(shared[:3])} -- so the term hides nothing a reader "
                    f"would have to ask about")
    return ""


_SHARED = ("\n- Use **one single coined term** across every passage above: they share a "
           "semantic, and the point is that learning the term once explains all of them. "
           "Return the same `term` for each passage.")


def _collapse(entries):
    """One entry per coined term, keeping the first occurrence's key and answer."""
    out, seen = [], {}
    for entry in entries:
        key = entry.term.lower()
        if key in seen:
            seen[key].restores.setdefault("also", []).append(
                entry.restores.get("unit", ""))
            continue
        seen[key] = entry
        out.append(entry)
    return out


def _rename(surface, chosen, entries, existing):
    """Replace every occurrence of a renamed unit's label outside its own span."""
    taken = [(edit.start, edit.end) for edit in existing]
    out = []
    by_unit = {entry.restores.get("unit"): entry for entry in entries}
    for unit in chosen:
        entry = by_unit.get(unit.id)
        if entry is None:
            continue
        label = unit.label
        if len(label) < 4:
            continue
        start = 0
        while True:
            found = surface.text.find(label, start)
            if found == -1:
                break
            start = found + len(label)
            if any(low <= found and found + len(label) <= high for low, high in taken):
                continue
            if any(found < high and low < found + len(label) for low, high in taken):
                continue
            taken.append((found, found + len(label)))
            out.append(Edit(start=found, end=found + len(label), original=label,
                            replacement=entry.term, surface=surface.name))
    return out


def verify(surface_before: str, surface_after: str, entries, task) -> str:
    """Design 4's P4 postconditions for J. '' when they hold."""
    for entry in entries:
        if entry.op != "jargon":
            continue
        if occurrences(surface_before, entry.term):
            return (f"{entry.id}: the coined term {entry.term!r} already occurs in the "
                    f"single-turn artifact")
        if not occurrences(surface_after, entry.term):
            return f"{entry.id}: the coined term {entry.term!r} occurs nowhere"
        replaced = entry.restores.get("text", "").strip()
        if replaced and replaced in surface_after:
            return (f"{entry.id}: the passage {entry.term!r} replaced is still in the "
                    f"perturbed artifact")
    return ""
