"""One base task, end to end: T0 -> T1 -> T2 -> T3, and the record it emits (design 2, 7).

There is deliberately nothing behind T3.  The design rejects both model gates that could
have gone there: completeness cannot be measured by a model that cannot separate "the
information is missing" from "a solver failed to use it", and necessity is already
guaranteed by the subtraction contracts.  What is left is mechanical -- and T2, the
identity check, is where correctness actually lives.

The recipes are interchangeable from here: `pipeline` never imports one by name, and a new
sub-scenario is a module in `recipes/` plus a line in its registry.
"""

from __future__ import annotations

import json
import time
from pathlib import Path

from ..common.config import Config
from ..common.journal import Journal
from ..common.llm import Client, ProviderError
from ..common.plsql import signature
from ..common.runner import Outcome
from . import grading, leakage, prompts, recipes
from ..common.ask import text as ask_text
from .basetasks import BaseTask
from .materials import Built, block

_T3_FEEDBACK = """
# The previous attempt was rejected

{problem}

Write it again, without that."""


def _models(config: Config) -> dict:
    return {"t1": f"{config.model}/{config.t1_effort}",
            "t3": f"{config.model}/{config.t3_effort}",
            "prompt_variant": config.prompt_variant}


def _vocabulary(prompt: str, base: BaseTask, built: Built) -> tuple[str, str] | None:
    """The one check every T3 request faces: does it spell the database out?

    Only *distinctive* names are rejected -- `Restaurant_Type`, `ResTypeDescription`,
    `para_StuID`.  An ordinary noun like `Student` or `Rating` is exactly what a business
    request is supposed to say, and gating it would make natural prose impossible
    (`single/leakage`).  Values are never checked: a threshold cannot be recovered from
    the database, so keeping it is required, not a leak.
    """
    found = leakage.leaks(prompt, built.facts.get("schema_words") or [])
    if not found:
        return None
    return ("prompt_leaks_schema",
            "the request must name the business, not the database; these are spelled as "
            "the schema spells them and must be described in words instead: "
            + ", ".join(found[:8]))


def _write_prompt(base: BaseTask, built: Built, recipe, client: Client, config: Config,
                  journal: Journal) -> tuple[str, str, str]:
    """T3, the shared vocabulary check, and whatever else the recipe puts on top."""
    contract = recipe.CONTRACT
    chosen = prompts.variant(config.prompt_variant)
    budget = chosen.budget or config.prompt_budget_chars
    problem = ""
    status = ""
    prompt = ""
    has_materials = bool(built.materials)

    for attempt in range(1, config.material_retries + 2):
        prompt = ask_text(
            client, journal,
            prompts.T3.format(
                dialect=prompts.DIALECT_NAMES[base.dialect],
                wellrounded_prompt=base.wellrounded_prompt,
                schema=base.schema_text,
                materials=block(built.materials),
                keeps=contract.keeps, drops=contract.drops + chosen.drops,
                register=contract.register,
                reference=(prompts.REFERENCE.format(register=contract.register)
                           if has_materials else prompts.NO_MATERIALS),
                register_block=chosen.register + prompts.BUDGET.format(budget=budget),
                signature=signature(base.modified_plsql).anonymous,
                submission=grading.instruction(built.grading),
                notes=(contract.notes + "\n" if contract.notes else "")
                      + ("" if not problem else _T3_FEEDBACK.format(problem=problem)),
                JSON=prompts._JSON),
            "prompt", stage="t3", label=f"t3.{base.scenario}.{attempt}",
            effort=config.t3_effort, attempt=attempt)

        verdict = None
        if contract.enforce_vocabulary:
            verdict = _vocabulary(prompt, base, built)
        if verdict is None:
            checker = getattr(recipe, "check_prompt", None)
            verdict = checker(prompt, built, base) if checker else None
        journal.event("t3_check", attempt=attempt,
                      passed=verdict is None,
                      reason="" if verdict is None else verdict[1][:400])
        if verdict is None:
            return prompt, "", ""
        status, problem = verdict

    return prompt, status, problem


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Outcome:
    started = time.time()

    def finish(status: str, stage: str, detail: str = "", record=None,
               **debris) -> Outcome:
        outcome = Outcome(task_id=base.task_id, dialect=base.dialect,
                          scenario=base.scenario, status=status, stage=stage,
                          detail=detail, seconds=round(time.time() - started, 1),
                          cost_usd=round(journal.cost, 5), record=record, debris=debris)
        journal.event("finished", status=status, stage=stage, detail=detail[:2000],
                      seconds=outcome.seconds, cost_usd=outcome.cost_usd)
        return outcome

    journal.event("start", task_id=base.task_id, dialect=base.dialect,
                  scenario=base.scenario, database=base.database,
                  base_run=config.base_run)

    try:
        recipe = recipes.recipe(base.scenario)
    except KeyError as error:
        return finish("no_recipe", "t0", str(error))

    try:
        # --- T0 -------------------------------------------------------------------
        status = recipe.applicable(base, config)
        journal.event("t0", applicable=status is None, status=status or "")
        if status:
            return finish(status, "t0", f"{base.scenario} cannot carry this base task")

        # --- T1 + T2 --------------------------------------------------------------
        built = recipe.build(base, client, config, journal)
        if not built.ok:
            return finish(built.status, "t1", built.detail)

        # The vocabulary every recipe is measured against, derived once from the gold.
        # Recorded on every task whether or not the contract enforces it, because the
        # number is the point: it is the mechanical form of "does the prompt still name
        # tables and columns?" and it is what a report can show per scenario.
        items = built.facts.get("inventory") or leakage.inventory(base)
        built.facts["inventory"] = items
        built.facts["schema_words"] = leakage.schema_words(items)

        # --- T3 -------------------------------------------------------------------
        if getattr(recipe, "SKIP_T3", False):
            # B3 and A1 subtract nothing: the well-rounded prompt is already the right
            # prompt (design 4).  A recipe may still *frame* it mechanically -- A1 appends
            # the signature and the output format -- but no model writes it.
            framer = getattr(recipe, "frame", None)
            prompt = framer(base, built) if framer else base.wellrounded_prompt
            journal.event("t3_skipped", reason="the scenario subtracts nothing",
                          framed=framer is not None)
        else:
            prompt, status, problem = _write_prompt(base, built, recipe, client, config,
                                                    journal)
            if status:
                return finish(status, "t3", problem, singleturn_prompt=prompt)

    except ProviderError as error:
        return finish("provider_error", "llm", str(error))
    except Exception as error:  # noqa: BLE001 - one task must not take the run down
        journal.event("exception", error=f"{type(error).__name__}: {error}")
        return finish("internal_error", "pipeline", f"{type(error).__name__}: {error}")

    record = {
        "task_id": base.task_id,
        "scenario": base.scenario,
        "dialect": base.dialect,
        "singleturn_prompt": prompt,
        "materials": [material.as_record() for material in built.materials],
        "db_context": {"database": base.database, "dialect": base.dialect,
                       "schema_text": base.schema_text, "preamble": base.preamble},
        "grading": built.grading,
        "gold_plsql": base.modified_plsql,
        "calls": base.calls,
        "single_turn": {
            "recipe": base.scenario,
            "base_run": config.base_run,
            "base_task": base.task_id,
            "identity": built.identity,
            "hidden": built.hidden,
            "models": _models(config),
            "prompt_chars": {"wellrounded": len(base.wellrounded_prompt),
                             "singleturn": len(prompt)},
            "material_chars": {material.file: len(material.text)
                               for material in built.materials},
            # What the request and its materials still spell out of the database, and
            # whether that was enforced or only measured (design 2a).
            "leakage": {
                "gated": len(built.facts.get("schema_words") or []),
                "enforced": bool(recipe.CONTRACT.enforce_vocabulary),
                "prompt": leakage.leaks(prompt,
                                        built.facts.get("schema_words") or []),
                "materials": {
                    material.file: leakage.leaks(
                        material.text, built.facts.get("schema_words") or [])
                    for material in built.materials
                    if material.file.endswith(".md")},
            },
        },
    }
    record["_material_texts"] = {material.file: material.text
                                 for material in built.materials}
    return finish("ok", "done", record=record)


def write(root: Path, outcome: Outcome) -> None:
    """One directory per task: `task.json` and the material files, side by side.

    The materials are files because that is what the solver receives, and because reading
    a design document as an attachment is the scenario being modelled.
    """
    record = dict(outcome.record or {})
    texts = record.pop("_material_texts", {})
    folder = root / "tasks" / outcome.task_id
    folder.mkdir(parents=True, exist_ok=True)
    for name, text in texts.items():
        (folder / name).write_text(text, encoding="utf-8")
    (folder / "task.json").write_text(
        json.dumps(record, ensure_ascii=False, indent=2), encoding="utf-8")
