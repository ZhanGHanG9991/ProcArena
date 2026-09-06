"""One single-turn task, perturbed: P0 -> P4, and the record it emits (design 4, 8).

The middle of this file is a **loop over three operator names**, not three named stages,
and that is the whole architectural claim of the implementation document made concrete:
the operators differ in what they do to a fact, not in how they are run.  A scenario that
sets x = 0 contributes a count of zero and the iteration is a no-op, so there is no
`if scenario == "b3"` anywhere -- B3 takes no jargon because `profiles/b3.py` says
`jargon=lambda units: 0`, and the pipeline never learns why.

Surfaces are re-applied between operators, so masking genuinely sees the jargonised text
and contradiction genuinely sees the masked text.  Each operator's edits are kept as their
own `Layer`, in the coordinates of the text that operator was given; P4 reverts layer by
layer (see `verify.py`).
"""

from __future__ import annotations

import json
import random
import time
from pathlib import Path

from ..common.config import Config
from ..common.edits import Edit
from ..common.edits import apply as apply_edits
from ..common.journal import Journal
from ..common.llm import Client, ProviderError
from ..common.runner import Outcome
from . import ops, profiles, requirements, surfaces as surf, verify
from .oracle import OPS, number
from .prompts import FEEDBACK
from .singleturn import SingleTurnTask

# Commonsense and reasoning run before jargon so that their shortfall -- a text that
# offers no general convention or no derivable rule -- flows into the jargon count instead
# of dropping the record.  env_contradiction runs before contradiction for the same
# reason: an E draw whose gates fail falls back to C, which has not run yet.
ORDER = ("commonsense", "reasoning", "jargon", "mask", "env_contradiction",
         "contradiction")
NON_RETRYABLE = {"revert_mismatch", "frozen_artifact_modified", "no_surface",
                 "surface_too_small", "prompt_not_segmentable",
                 "knowledge_kind_unavailable", "env_no_real_reference"}
# A failed count here is reassigned, not fatal: knowledge kinds fall back to jargon,
# the environment kind falls back to the requirement-internal contradiction.
FALLBACK = {"commonsense": "jargon", "reasoning": "jargon",
            "env_contradiction": "contradiction"}


def _models(config: Config) -> dict:
    return {"p1": f"{config.model}/{config.p1_effort}",
            "p1c": f"{config.model}/{config.p1_effort}",
            "p1r": f"{config.model}/{config.p1_effort}",
            "p2": f"{config.model}/{config.p2_effort}",
            "p3": f"{config.model}/{config.p3_effort}",
            "p3e": f"{config.model}/{config.p3_effort}",
            "p5": f"{config.p5_model or config.model}/{config.p5_effort}"}


# --- the per-task draws ----------------------------------------------------------------

def _weights(spec: str, count: int) -> list[float]:
    parts = [part.strip() for part in (spec or "").split(":")]
    try:
        values = [max(0.0, float(part)) for part in parts]
    except ValueError:
        values = []
    if len(values) != count or not any(values):
        values = [1.0] * count
    return values


def sample_knowledge(counts: dict, task: SingleTurnTask, config: Config,
                     profile) -> dict:
    """Allocate the enabled knowledge kinds across slots, per task.

    Seeded by the task id so a rebuild is the same task; sampled at all so the corpus
    carries a mix rather than every task taking every kind (design decision: the kinds
    are drawn, not stacked).

    **How many slots there are to allocate is the whole question**, and there are two
    answers.  By default the jargon budget *is* the pool -- x slots in, x slots out --
    which keeps the total perturbation count exactly where the profile put it.  That was
    the original design, and measuring it is what showed its cost: with `x` between 1 and
    3, and commonsense and reasoning each capped at one, a scenario has 1.0 (B4) to 3.0
    (A2) knowledge slots for *three* kinds to share.  Asking for 0.7 commonsense **and**
    0.7 reasoning per task then needs 1.4 of them, which B4 does not have at all and B1
    and A5 can only just afford by starving jargon.

    `--knowledge-additive` is the other answer: commonsense and reasoning get their own
    slots on top, so the pool is `x + their caps` and jargon is still held to `x`.  The
    total number of perturbations goes up, deliberately -- that is the point, and it is
    why the flag exists rather than the behaviour simply changing.  Note that the
    budget-share guard in `Counts.resolve` does not fire here: it guards *overrides* of
    the profile's own counts, and this is the profile's count plus a declared knowledge
    allowance, which is exactly why `--jargon 3` could not be used for the same job (it
    tripped the guard and dropped six of ten B1 tasks at P0).
    """
    budget = counts.get("jargon", 0)
    counts["commonsense"] = counts.get("commonsense", 0)
    counts["reasoning"] = counts.get("reasoning", 0)
    enabled = [kind for kind in ("jargon", "commonsense", "reasoning")
               if kind in {part.strip() for part in config.knowledge_kinds.split(",")}
               and kind in profile.knowledge_kinds]
    if budget <= 0 or enabled == ["jargon"] or not enabled:
        return counts
    caps = {"jargon": budget, "commonsense": config.commonsense_cap,
            "reasoning": config.reasoning_cap}
    weights = dict(zip(("jargon", "commonsense", "reasoning"),
                       _weights(config.knowledge_mix, 3)))
    slots = budget
    if config.knowledge_additive:
        slots += sum(caps[kind] for kind in enabled
                     if kind != "jargon" and weights[kind] > 0)
    rng = random.Random(f"{task.task_id}:knowledge")
    drawn = {kind: 0 for kind in ("jargon", "commonsense", "reasoning")}
    for _ in range(slots):
        open_kinds = [kind for kind in enabled
                      if drawn[kind] < caps[kind] and weights[kind] > 0]
        if not open_kinds:
            # Jargon is the kind that is always available -- but never past `budget`,
            # or the additive allowance would silently become extra jargon.
            if drawn["jargon"] < budget:
                drawn["jargon"] += 1
            continue
        drawn[rng.choices(open_kinds,
                          [weights[kind] for kind in open_kinds])[0]] += 1
    counts.update(drawn)
    return counts


def sample_contradiction(counts: dict, task: SingleTurnTask, config: Config,
                         profile) -> dict:
    """Draw the contradiction's kind: requirement-internal (C) or environment (E)."""
    budget = counts.get("contradiction", 0)
    counts["env_contradiction"] = counts.get("env_contradiction", 0)
    allowed = config.env_schema and profile.env_contradiction
    forced = config.contradiction_kind
    if budget <= 0 or (not allowed and forced != "env_schema"):
        return counts
    if forced == "requirement":
        return counts
    if forced == "env_schema":
        counts["env_contradiction"], counts["contradiction"] = budget, 0
        return counts
    weights = _weights(config.contradiction_mix, 2)
    rng = random.Random(f"{task.task_id}:contradiction")
    if rng.choices(("requirement", "env_schema"), weights)[0] == "env_schema":
        counts["env_contradiction"], counts["contradiction"] = budget, 0
    return counts


# --- P0 -------------------------------------------------------------------------------

def load_surfaces(task: SingleTurnTask, profile) -> surf.Loaded:
    """The spec-carriers of design 3, segmented. A prompt is a surface like any other."""
    wanted = list(profile.surfaces)
    for claim in profile.claims:
        if claim.surface not in wanted:
            wanted.append(claim.surface)

    by_name = {}
    for name in wanted:
        if name == surf.PROMPT:
            by_name[name] = surf.segment_prompt(task.prompt)
            continue
        if name not in task.materials:
            continue
        text = task.materials[name]
        finder = profile.editable.get(name)
        if finder is None:
            by_name[name] = surf.whole(name, text, task.kinds.get(name, ""))
            continue
        spans = finder(text)
        if not spans:
            raise surf.NotSegmentable(
                f"{name} declares an editable region that could not be located")
        by_name[name] = surf.Surface(
            name=name, text=text, kind=task.kinds.get(name, ""),
            editable=tuple(spans),
            frozen=tuple(surf._editable_from(list(spans), len(text))),
            refresh=finder)
    return surf.Loaded(by_name)


def extract_units(loaded: surf.Loaded, profile, task) -> dict:
    """The profile's units, minus anything an edit could not legally touch.

    A prompt's submission instruction is a bullet in three of the nine scenarios, so it
    parses as an instruction unit and is also frozen (design 2.4).  Filtering here rather
    than in each extractor keeps that from being nine separate special cases -- a passage
    the surface will not accept an edit for is not a unit of that surface.
    """
    out = {}
    for surface in loaded.values():
        found = []
        for unit in profile.extract(surface, task):
            probe = Edit(start=unit.span.start, end=unit.span.end, original="",
                         replacement="", surface=surface.name)
            if surface.accepts(probe):
                found.append(unit)
        out[surface.name] = found
    return out


def all_units(units: dict) -> list:
    return [unit for group in units.values() for unit in group]


# --- the build ------------------------------------------------------------------------

def build(task: SingleTurnTask, client: Client, config: Config,
          journal: Journal) -> Outcome:
    started = time.time()

    def finish(status: str, stage: str, detail: str = "", record=None,
               **debris) -> Outcome:
        outcome = Outcome(task_id=task.task_id, dialect=task.dialect,
                          scenario=task.scenario, status=status, stage=stage,
                          detail=detail, seconds=round(time.time() - started, 1),
                          cost_usd=round(journal.cost, 5), record=record, debris=debris)
        journal.event("finished", status=status, stage=stage, detail=detail[:2000],
                      seconds=outcome.seconds, cost_usd=outcome.cost_usd)
        return outcome

    journal.event("start", task_id=task.task_id, scenario=task.scenario,
                  dialect=task.dialect, single_run=task.single_run,
                  variant=task.variant)

    try:
        profile = profiles.profile(task.scenario, task.variant, task.dialect)
    except KeyError as error:
        return finish("no_profile", "p0", str(error))

    try:
        # --- P0 -- mechanical, free -------------------------------------------------
        try:
            loaded = load_surfaces(task, profile)
        except surf.NotSegmentable as error:
            return finish("prompt_not_segmentable", "p0", str(error))
        if not loaded.by_name:
            return finish("no_surface", "p0",
                          f"none of {profile.surfaces} is present in this task")

        units = extract_units(loaded, profile, task)
        counts, breach = profile.counts.resolve(all_units(units), config, task)
        counts = sample_knowledge(counts, task, config, profile)
        counts = sample_contradiction(counts, task, config, profile)
        journal.event("p0", surfaces=sorted(loaded.by_name),
                      units={name: len(group) for name, group in units.items()},
                      counts=counts)
        if breach:
            return finish("surface_too_small", "p0", breach)
        if not any(counts.values()):
            return finish("surface_too_small", "p0",
                          "every operator resolved to a count of zero")

        original = _texts(task, loaded)
        registry = ops.registry()
        ctx = ops.Ctx(client=client, config=config, journal=journal, task=task)

        fence = ops.Fence()
        layers: list[verify.Layer] = []
        entries = []

        for name in ORDER:
            wanted = counts.get(name, 0)
            if wanted <= 0:
                journal.event("operator_skipped", op=name,
                              reason="this scenario sets the count to zero")
                continue
            operator = profile.override.get(name, registry[name])
            result = None
            ctx.feedback = ""
            for attempt in range(1, config.material_retries + 2):
                result = operator(loaded, units, wanted, fence, profile, ctx)
                journal.event("operator", op=name, attempt=attempt,
                              status=result.status or "ok", detail=result.detail[:400],
                              edits=len(result.edits), entries=len(result.entries))
                if result.ok or result.status in NON_RETRYABLE:
                    break
                ctx.feedback = FEEDBACK.format(problem=result.detail)
            if not result.ok:
                heir = FALLBACK.get(name)
                if heir is not None:
                    # A knowledge kind this text cannot host, or an E draw whose gates
                    # failed, is a reassignment, not a drop: the slots flow to the kind
                    # that is always available, and the record is still built at full
                    # count.  ORDER guarantees the heir has not run yet.
                    counts[name], counts[heir] = 0, counts.get(heir, 0) + wanted
                    journal.event("count_reassigned", op=name, to=heir, count=wanted,
                                  reason=result.status, detail=result.detail[:400])
                    continue
                return finish(result.status, _stage(name), result.detail)

            layers.append(verify.Layer(op=name, edits=list(result.edits)))
            entries += result.entries
            fence.absorb(name, result.entries,
                         [unit for group in units.values() for unit in group
                          if unit.id in {entry.restores.get("unit")
                                         for entry in result.entries}])
            loaded, problem = _reapply(loaded, result.edits)
            if problem:
                return finish("frozen_artifact_modified", _stage(name), problem)
            units = extract_units(loaded, profile, task)

        entries = number(entries)
        perturbed = _texts(task, loaded)

        # --- P4 -- mechanical, and where correctness lives ---------------------------
        verdict = verify.check(task, profile, original, perturbed, layers, entries)
        journal.event("p4", status=verdict.status or "ok", detail=verdict.detail[:600],
                      entries=len(entries))
        if verdict.failed:
            return finish(verdict.status, "p4", verdict.detail,
                          edit_log=[_as_record(layer) for layer in layers])

        # --- P5 -- the requirement inventory, for the loc fallback -------------------
        # Deliberately after P4 and deliberately not fatal.  The inventory is an optional
        # answering channel, not part of what makes the task a task: a build that reaches
        # here has already produced a correct, revertible, gradable record, and losing it
        # because the last stage could not write clean prose would be the tail wagging the
        # dog.  `multi requirements` fills in what this skipped.
        inventory, req_meta = [], {"status": "off", "count": 0}
        if config.build_requirements:
            inventory, req_meta = requirements.build_inventory(
                task, perturbed, entries, client=client, config=config, journal=journal)
            if req_meta.get("status") != "ok":
                journal.event("p5_skipped", status=req_meta.get("status"),
                              detail=req_meta.get("detail", "")[:400])

    except ProviderError as error:
        return finish("provider_error", "llm", str(error))
    except Exception as error:  # noqa: BLE001 - one task must not take the run down
        journal.event("exception", error=f"{type(error).__name__}: {error}")
        return finish("internal_error", "pipeline", f"{type(error).__name__}: {error}")

    record = emit(task, profile, loaded, perturbed, entries, counts, config, layers,
                  inventory, req_meta)
    return finish("ok", "done", record=record)


def _stage(op_name: str) -> str:
    return {"jargon": "p1", "commonsense": "p1c", "reasoning": "p1r", "mask": "p2",
            "contradiction": "p3", "env_contradiction": "p3e"}[op_name]


def _texts(task: SingleTurnTask, loaded: surf.Loaded) -> dict[str, str]:
    """Every artifact the solver receives, perturbed or not.

    Masking's postcondition is that the fact is absent from *all* of them, so the
    unperturbed materials have to be in this dictionary too.
    """
    out = {surf.PROMPT: task.prompt, **task.materials}
    for surface in loaded.values():
        out[surface.name] = surface.text
    return out


def _reapply(loaded: surf.Loaded, items) -> tuple[surf.Loaded, str]:
    out = loaded
    for name in {item.surface for item in items}:
        if name not in loaded:
            return loaded, f"an operator returned an edit for the unknown surface {name}"
        surface = loaded[name]
        mine = [item for item in items if item.surface == name]
        rejected = surface.rejects(mine)
        if rejected:
            return loaded, (f"{len(rejected)} edit(s) fell outside the editable region "
                            f"of {name}")
        try:
            out = out.replace(surface.with_text(apply_edits(surface.text, mine)))
        except (ValueError, surf.NotSegmentable) as error:
            return loaded, f"{name}: {error}"
    return out, ""


def _as_record(layer: verify.Layer) -> dict:
    return {"op": layer.op,
            "edits": [{"surface": item.surface, "start": item.start, "end": item.end,
                       "original": item.original, "replacement": item.replacement,
                       "result_start": item.result_start, "result_end": item.result_end}
                      for item in layer.edits]}


# --- the emitted record ---------------------------------------------------------------

_ANNOUNCE = {
    "none": "",
    "generic": ("The specification you have been given may be incomplete or may contain "
                "errors. You can ask the user for clarification."),
}


def emit(task: SingleTurnTask, profile, loaded: surf.Loaded, perturbed: dict,
         entries, counts: dict, config: Config, layers,
         inventory: list | None = None, req_meta: dict | None = None) -> dict:
    """Design 8, field by field.

    Built explicitly rather than by copying the single-turn record and editing it, because
    that is what keeps `single_turn.hidden` out of it: `hidden` is the answer key to the
    *code* and the oracle is the answer key to the *information*, and confusing the two is
    how a simulator ends up handing over the gold.
    """
    prompt = perturbed.get(surf.PROMPT, task.prompt)
    materials = []
    for name in task.materials:
        materials.append({"file": name, "kind": task.kinds.get(name, ""),
                          "perturbed": perturbed.get(name) != task.materials[name]})

    announce = _ANNOUNCE.get(config.announce)
    if config.announce == "counts":
        announce = (f"{_ANNOUNCE['generic']} There are {len(entries)} such issues in "
                    f"this task.")

    record = {
        "task_id": task.task_id,
        "scenario": task.scenario,
        "dialect": task.dialect,
        "multiturn_prompt": prompt,
        "materials": materials,
        "framing": {"announce": config.announce, "statement": announce,
                    "channels": ["ask_user", "tools"]},
        "oracle": [entry.as_record() for entry in entries],
        # The oracle's counterpart for the fallback channel: what the procedure is *for*,
        # in prose that carries none of it.  A sibling of `oracle` rather than a member of
        # it, because the two are answered by different modules under different rules --
        # an oracle answer is returned verbatim and an inventory item is only ever a
        # source to answer from.
        "requirements": [item.as_record() for item in (inventory or [])],
        "db_context": task.db_context,
        "grading": task.grading,
        "gold_plsql": task.gold_plsql,
        "calls": task.calls,
        "multi_turn": {
            "recipe": task.scenario,
            "variant": task.variant,
            "single_run": task.single_run,
            "single_task": task.task_id,
            "surface": [surface.name for surface in loaded.values()
                        if perturbed.get(surface.name) != _original_of(task, surface.name)],
            "frozen": [name for name in profile.frozen if name in task.materials]
                      + ["signature", "db_context"],
            "counts": counts,
            "applied": {op: sum(1 for entry in entries if entry.op == op)
                        for op in OPS},
            "tier": "full",
            "revert_verified": True,
            "models": _models(config),
            "material_chars": {name: len(text) for name, text in perturbed.items()
                               if name != surf.PROMPT},
            "prompt_chars": {"singleturn": len(task.prompt), "multiturn": len(prompt)},
            "requirements": {**(req_meta or {"status": "off", "count": 0}),
                             "disabled": sum(1 for item in (inventory or [])
                                             if item.covers),
                             "backfilled": False},
        },
    }
    record["_material_texts"] = {name: perturbed.get(name, text)
                                 for name, text in task.materials.items()}
    record["_edit_log"] = [_as_record(layer) for layer in layers]
    return record


def _original_of(task: SingleTurnTask, name: str) -> str:
    return task.prompt if name == surf.PROMPT else task.materials.get(name, "")


def write(root: Path, outcome: Outcome) -> None:
    """One directory per task: `task.json`, the materials beside it, and the edit log.

    The materials are written whether or not they were perturbed, so the directory is
    self-contained and diffs cleanly against its single-turn parent -- which is the
    paired-task invariant (design 2.1) made checkable with `diff -r`.
    """
    record = dict(outcome.record or {})
    texts = record.pop("_material_texts", {})
    log = record.pop("_edit_log", [])
    folder = root / "tasks" / outcome.task_id
    folder.mkdir(parents=True, exist_ok=True)
    for name, text in texts.items():
        (folder / name).write_text(text, encoding="utf-8")
    (folder / "task.json").write_text(
        json.dumps(record, ensure_ascii=False, indent=2), encoding="utf-8")
    (folder / "edits.json").write_text(
        json.dumps({"layers": log}, ensure_ascii=False, indent=2), encoding="utf-8")
