"""P1c -- commonsense compression.

Removes the explicit statement of a convention **any competent reader already knows** and
leaves the convention's plain name in its place, so the text reads as written for someone
who brings that knowledge.  The skill under test is **supplying general knowledge**: a
solver either brings the convention, or asks.

Runs first in the knowledge family, before jargon, so that a shortfall here -- a document
that simply states no general conventions -- flows to jargon rather than dropping the
record.  Unlike jargon, the model *chooses* the passages: whether a passage states general
knowledge is its judgement, so it is shown every candidate and picks up to `count`.
"""

from __future__ import annotations

from ...common.ask import ask
from ..oracle import Entry
from ..surfaces import Loaded
from . import Ctx, Fence, Result
from .. import prompts
from .common import (anchor_names, compressed_against, content_words, edit_for, flat,
                     keep_indent, literals, parse_chosen, restates, text_of)

_OFFER_CAP = 12   # candidates shown to the model; a prompt is not a haystack


def run(surfaces: Loaded, units: dict, count: int, fence: Fence, profile,
        ctx: Ctx) -> Result:
    if count <= 0:
        return Result()

    name = profile.jargon_surface or profile.surfaces[0]
    if name not in surfaces:
        return Result.drop("no_surface", f"{name} is not among this task's materials")
    surface = surfaces[name]

    candidates = fence.free([unit for unit in units.get(name, [])
                             if unit.kind in profile.jargon_kinds], lambda _: surface)
    if not candidates:
        return Result.drop("knowledge_kind_unavailable",
                           f"no unit of kind {'/'.join(profile.jargon_kinds)} is free")

    offered = candidates[:_OFFER_CAP]
    handles = {f"U{index + 1}": unit for index, unit in enumerate(offered)}
    prompt = prompts.COMMONSENSE.format(
        register=profile.register, count=count,
        surface=prompts.surface_block(surface.name, surface.text),
        passages=prompts.passages([(key, unit.text(surface))
                                   for key, unit in handles.items()]),
        notes=profile.notes, feedback=ctx.feedback, JSON=prompts._JSON)

    try:
        parsed = ask(ctx.client, ctx.journal, prompt, ("conventions",), stage="p1c",
                     label=f"p1c.{profile.scenario}.commonsense",
                     effort=ctx.config.p1_effort, units=len(offered))
    except ValueError as error:
        return Result.drop("commonsense_not_common", str(error))
    items, problem = parse_chosen(parsed.data, "conventions", set(handles), count)
    if problem:
        return Result.drop("commonsense_not_common", problem)
    if not items:
        return Result.drop("knowledge_kind_unavailable",
                           "the model found no passage stating a general convention")

    known = anchor_names(ctx.task)
    edits, entries = [], []
    for item in items:
        unit = handles[item["unit"]]
        original = unit.text(surface)
        replacement = keep_indent(text_of(item.get("replacement")), original)
        concept = str(item.get("concept", "")).strip()
        answer = text_of(item.get("answer")).strip()

        if not concept or not answer or not replacement.strip():
            return Result.drop("commonsense_not_common",
                               f"passage {unit.id} came back without a concept, an "
                               f"answer or a replacement")
        if replacement.strip() == original.strip():
            return Result.drop("commonsense_not_common",
                               f"the replacement for {unit.id} is the passage unchanged")
        # In substance, not verbatim -- see `common.restates`.  "the strict less-than
        # comparison" names the same convention as "strict less-than" and is a different
        # string; a substring test rejects the rewrite for wording it naturally.
        if not restates(concept, replacement):
            return Result.drop("commonsense_not_common",
                               f"the rewritten passage for {unit.id} never names "
                               f"{concept!r}, so the reader cannot tell what knowledge "
                               f"is assumed")
        # Something must actually be gone -- see `common.compressed`.  A convention with
        # a value loses the value; a value-less one (SQL comparison semantics, LIKE
        # matching, natural result order) loses the concrete wording instead, and
        # routinely gets *longer* doing it, so length alone cannot be the test.
        if not compressed_against(original, replacement, answer):
            return Result.drop(
                "commonsense_not_common",
                f"the rewritten passage for {unit.id} still spells out the convention "
                f"it claims to assume, so nothing was compressed")
        # Orientation stays: schema and parameter names in the original survive.
        anchors = {word for word in content_words(original) if word in known}
        lost = {word for word in anchors if word not in flat(replacement)}
        if lost:
            return Result.drop(
                "commonsense_not_common",
                f"the rewritten passage for {unit.id} dropped the identifier(s) "
                f"{', '.join(sorted(lost)[:4])}, which say where the rule applies")

        if ctx.config.commonsense_probe:
            problem = _probe(replacement, concept, answer, original, ctx)
            if problem:
                return Result.drop("commonsense_not_common", f"{unit.id}: {problem}")

        edits.append(edit_for(surface, unit, replacement))
        entries.append(Entry(
            id="", op="commonsense",
            key=str(item.get("key") or f"what does {concept} mean here?").strip(),
            aliases=[concept] + [str(alias).strip()
                                 for alias in (item.get("aliases") or [])
                                 if str(alias).strip()],
            answer=answer,
            anchor={"file": surface.name, "section": unit.label, "stage": "commonsense",
                    "span": [unit.span.start, unit.span.end]},
            restores={"text": original, "unit": unit.id, "concept": concept}))

    return Result(edits=edits, entries=entries)


def _probe(replacement: str, concept: str, answer: str, original: str,
           ctx: Ctx) -> str:
    """The inverse of jargon's guess gate: a Flash call must supply the convention.

    A compression only a stronger model could decode is not commonsense -- it is a mask
    wearing commonsense's clothes, and the record would then test the wrong skill.
    '' when the probe decodes it.
    """
    parsed = ask(ctx.client, ctx.journal,
                 prompts.COMMONSENSE_PROBE.format(passage=replacement, concept=concept,
                                                  JSON=prompts._JSON),
                 ("meaning",), stage="p1c", label="p1c.commonsense.probe",
                 effort="low", model=ctx.config.screen_model)
    meaning = text_of(parsed.data.get("meaning")).strip()
    if not meaning or meaning.lower().startswith("unknown"):
        return (f"a cheap model could not supply the convention behind {concept!r}, so "
                f"it is not common knowledge -- choose a genuinely general convention")
    # What this probe exists to decide is in its own docstring: *a compression only a
    # stronger model could decode is not commonsense*.  Not answering `unknown` is that
    # test, and for a value-less convention it is the whole of it.
    #
    # Comparing the reading against the removed statement only works when the convention
    # carries a value, because then both sides name it.  Where it does not, the two are
    # answering different questions -- the recorded answer states the rule in this task's
    # own terms ("the third argument must be at least 25"), the probe states it
    # generically ("true when the first value is greater than or equal to the second") --
    # and they share almost no words while both being right.  Measured on b1 and a5 that
    # rejected 32 correct decodings, including `'positive numeric value'` read as "a
    # number greater than zero".
    values = {value for value in literals(answer) if value in original}
    if not values or (literals(meaning) & values):
        return ""
    return (f"a cheap model read {concept!r} as {meaning[:80]!r}, which does not give "
            f"the value the removed statement stated -- the convention is not decodable")


def verify(artifacts: dict, entries, task) -> str:
    """P4 postconditions for S: the statement is gone, the concept is in place."""
    for entry in entries:
        if entry.op != "commonsense":
            continue
        removed = entry.restores.get("text", "").strip()
        if removed:
            for name, text in artifacts.items():
                if removed in text:
                    return (f"{entry.id}: the statement it compressed is still present "
                            f"in {name}")
        concept = entry.restores.get("concept", "").strip()
        where = entry.anchor.get("file", "")
        # `restates`, matching P1c: a verbatim test here would reject at P4 exactly the
        # rewrites the operator was just changed to accept.
        if concept and not restates(concept, artifacts.get(where, "")):
            return (f"{entry.id}: the concept {concept!r} appears nowhere in {where}, "
                    f"so the compression left no pointer")
    return ""
