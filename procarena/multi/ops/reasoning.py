"""P1r -- reasoning compression.

Replaces the concrete steps a passage spells out with the **governing rule (invariant)**
they exist to maintain, so the steps must be derived rather than read.  The skill under
test is **logical derivation**: a solver either derives the debit, the credit and the
rollback from "the ledger must balance", or asks.

Runs second in the knowledge family, after commonsense and before jargon, so that a
shortfall -- a document with no derivable rule -- flows to jargon rather than dropping the
record.  Like commonsense, the model *chooses* the passages from every candidate.
"""

from __future__ import annotations

from ...common.ask import ask
from ..oracle import Entry
from ..surfaces import Loaded
from . import Ctx, Fence, Result
from .. import prompts
from .common import (anchor_names, compressed, content_words, edit_for, flat,
                     keep_indent, literals, parse_chosen, restates, text_of)

_OFFER_CAP = 12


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
    prompt = prompts.REASONING.format(
        register=profile.register, count=count,
        surface=prompts.surface_block(surface.name, surface.text),
        passages=prompts.passages([(key, unit.text(surface))
                                   for key, unit in handles.items()]),
        notes=profile.notes, feedback=ctx.feedback, JSON=prompts._JSON)

    try:
        parsed = ask(ctx.client, ctx.journal, prompt, ("invariants",), stage="p1r",
                     label=f"p1r.{profile.scenario}.reasoning",
                     effort=ctx.config.p1_effort, units=len(offered))
    except ValueError as error:
        return Result.drop("reasoning_not_derivable", str(error))
    items, problem = parse_chosen(parsed.data, "invariants", set(handles), count)
    if problem:
        return Result.drop("reasoning_not_derivable", problem)
    if not items:
        return Result.drop("knowledge_kind_unavailable",
                           "the model found no passage whose steps follow from a rule")

    known = anchor_names(ctx.task)
    edits, entries = [], []
    for item in items:
        unit = handles[item["unit"]]
        original = unit.text(surface)
        replacement = keep_indent(text_of(item.get("replacement")), original)
        invariant = text_of(item.get("invariant")).strip()
        answer = text_of(item.get("answer")).strip()

        if not invariant or not answer or not replacement.strip():
            return Result.drop("reasoning_not_derivable",
                               f"passage {unit.id} came back without an invariant, an "
                               f"answer or a replacement")
        if replacement.strip() == original.strip():
            return Result.drop("reasoning_not_derivable",
                               f"the replacement for {unit.id} is the passage unchanged")
        # In substance, not verbatim -- see `common.restates`.  The model writes the
        # invariant in one field and the rewrite in another; the same claim worded with a
        # different connective is still the same claim.
        if not restates(invariant, replacement):
            return Result.drop("reasoning_not_derivable",
                               f"the rewritten passage for {unit.id} never states its "
                               f"own invariant, so this is deletion, not compression")
        carried = {value for value in literals(original)
                   if value not in unit.label
                   and value.strip("`'").lower() not in known}
        if not compressed(original, replacement, carried):
            return Result.drop(
                "reasoning_not_derivable",
                f"the rewritten passage for {unit.id} still states everything the "
                f"passage stated and is no shorter, so nothing was compressed")
        anchors = {word for word in content_words(original) if word in known}
        lost = {word for word in anchors if word not in flat(replacement)}
        if lost:
            return Result.drop(
                "reasoning_not_derivable",
                f"the rewritten passage for {unit.id} dropped the identifier(s) "
                f"{', '.join(sorted(lost)[:4])}, which say where the rule applies")

        if ctx.config.reasoning_probe:
            problem = _probe(replacement, answer, ctx)
            if problem:
                return Result.drop("reasoning_not_derivable", f"{unit.id}: {problem}")

        edits.append(edit_for(surface, unit, replacement))
        entries.append(Entry(
            id="", op="reasoning",
            key=str(item.get("key")
                    or f"what exactly must happen to satisfy: {invariant[:60]}?").strip(),
            aliases=[str(alias).strip() for alias in (item.get("aliases") or [])
                     if str(alias).strip()],
            answer=answer,
            anchor={"file": surface.name, "section": unit.label, "stage": "reasoning",
                    "span": [unit.span.start, unit.span.end]},
            restores={"text": original, "unit": unit.id, "invariant": invariant}))

    return Result(edits=edits, entries=entries)


def _probe(replacement: str, answer: str, ctx: Ctx) -> str:
    """A low-effort call must re-derive the removed behaviour from the invariant.

    The check is on overlap with the recorded answer -- the derivation must land on the
    same operations, not quote them.  A rule nothing can be derived from is a mask
    wearing reasoning's clothes.  '' when the probe derives it.
    """
    schema = (getattr(ctx.task, "db_context", None) or {}).get("schema_text", "")
    parsed = ask(ctx.client, ctx.journal,
                 prompts.REASONING_PROBE.format(passage=replacement, schema=schema,
                                                JSON=prompts._JSON),
                 ("behaviour",), stage="p1r", label="p1r.reasoning.probe",
                 effort="low")
    behaviour = text_of(parsed.data.get("behaviour")).strip()
    if not behaviour:
        return "the derivation probe returned nothing"
    shared_values = literals(answer) & literals(behaviour)
    shared_words = content_words(answer) & content_words(behaviour)
    if not shared_values and len(shared_words) < 2:
        return (f"a low-effort derivation from the invariant lands on none of the "
                f"removed operations -- the rule does not determine the steps")
    return ""


def verify(artifacts: dict, entries, task) -> str:
    """P4 postconditions for R: the steps are gone, the invariant is in place."""
    for entry in entries:
        if entry.op != "reasoning":
            continue
        removed = entry.restores.get("text", "").strip()
        if removed:
            for name, text in artifacts.items():
                if removed in text:
                    return (f"{entry.id}: the steps it compressed are still present "
                            f"in {name}")
        invariant = entry.restores.get("invariant", "").strip()
        where = entry.anchor.get("file", "")
        # `restates`, for the same reason P1r uses it: the operator accepted a rewrite
        # that expresses the invariant, not one that quotes it, so a verbatim test here
        # would reject at P4 exactly what P1r just approved.
        if invariant and not restates(invariant, artifacts.get(where, "")):
            return (f"{entry.id}: the invariant appears nowhere in {where}, so the "
                    f"compression left no rule to derive from")
    return ""
