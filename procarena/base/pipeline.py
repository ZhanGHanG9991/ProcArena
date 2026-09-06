"""One record, end to end: S1 -> S2 -> S3 -> S4, and the record it emits (design 1, 7).

Strictly sequential, each stage consuming the previous stage's accepted output.  A stage
that fails terminally ends the task with a design-8 status; nothing is dropped silently,
and the drop artefact carries whatever the task had produced up to that point, so a run's
failures are as diagnosable as its successes.
"""

from __future__ import annotations

import time

from ..common.config import Config
from ..common.corpus import Task
from ..common.journal import Journal
from ..common.llm import Client, ProviderError
from ..common.runner import Outcome
from .stages import s1_enhance, s2_prompt, s3_gate, s4_calls


def _models(config: Config) -> dict:
    return {
        "s1": f"{config.model}/{config.s1_effort}",
        "s2": f"{config.model}/{config.s2_effort}",
        "s3_screen": f"{config.screen_model}/{config.s3_screen_effort}",
        "s3_adjudicate": f"{config.model}/{config.s3_adjudicate_effort}",
        "s4": f"{config.model}/{config.s4_effort}->{config.s4_escalated_effort}",
    }


def build(task: Task, client: Client, config: Config, journal: Journal) -> Outcome:
    started = time.time()

    def finish(status: str, stage: str, detail: str = "", record=None,
               **debris) -> Outcome:
        outcome = Outcome(
            task_id=task.task_id, dialect=task.dialect, scenario=task.scenario,
            status=status, stage=stage, detail=detail,
            seconds=round(time.time() - started, 1),
            cost_usd=round(journal.cost, 5),
            record=record, debris=debris,
        )
        journal.event("finished", status=status, stage=stage, detail=detail[:2000],
                      seconds=outcome.seconds, cost_usd=outcome.cost_usd)
        return outcome

    journal.event("start", task_id=task.task_id, dialect=task.dialect,
                  scenario=task.scenario, database=task.database, source=task.source)

    try:
        # --- S1 -------------------------------------------------------------------
        enhanced = s1_enhance.run(task, client, config, journal)
        if not enhanced.ok:
            return finish(enhanced.status, "s1", enhanced.detail,
                          rounds=[vars(r) for r in enhanced.rounds])

        # --- S2 -------------------------------------------------------------------
        prompt = s2_prompt.run(task, client, config, journal,
                               modified_plsql=enhanced.modified_plsql,
                               rules=enhanced.rules)

        # --- S3 -------------------------------------------------------------------
        gate = s3_gate.run(task, client, config, journal, wellrounded_prompt=prompt,
                           modified_plsql=enhanced.modified_plsql, rules=enhanced.rules)
        if not gate.ok:
            return finish(gate.status, "s3", gate.detail,
                          modified_plsql=enhanced.modified_plsql,
                          wellrounded_prompt=gate.prompt, gate=gate.summary(),
                          rounds=[vars(r) for r in enhanced.rounds])

        # --- S4 -------------------------------------------------------------------
        suite = s4_calls.run(task, client, config, journal,
                             modified_plsql=enhanced.modified_plsql)
        if not suite.ok:
            return finish(suite.status, "s4", suite.detail,
                          modified_plsql=enhanced.modified_plsql,
                          wellrounded_prompt=gate.prompt,
                          calls=suite.calls, calls_meta=suite.summary(),
                          create_error=suite.create_error,
                          rounds=[vars(r) for r in enhanced.rounds])

    except ProviderError as error:
        return finish("provider_error", "llm", str(error))
    except Exception as error:  # noqa: BLE001 - one task must not take the run down
        journal.event("exception", error=f"{type(error).__name__}: {error}")
        return finish("internal_error", "pipeline", f"{type(error).__name__}: {error}")

    record = dict(task.record)
    record.update({
        "modified_plsql": enhanced.modified_plsql,
        "wellrounded_prompt": gate.prompt,
        "calls": suite.calls,
        "base_task": {
            "task_id": task.task_id,
            "source": task.source,
            "source_index": task.index,
            "dialect": task.dialect,
            "scenario": task.scenario,
            "database": task.database,
            "rounds": [
                {"round": item.round, "new_rule": item.new_rule,
                 "modified_plsql": item.modified_plsql, "attempts": item.attempts}
                for item in enhanced.rounds
            ],
            "complexity": s1_enhance.overall_complexity(task, enhanced),
            "gate": gate.summary(),
            "calls_meta": suite.summary(),
            "models": _models(config),
            "corpus_counters": task.counters,
        },
    })
    return finish("ok", "done", record=record)
