"""S4 -- call-suite regeneration (design 5).

The original suite is discarded: it was written against the original gold and stopped
being a meaningful reference the moment the gold changed.  A new suite is authored against
the enhanced procedure and accepted **mechanically**, never on the model's say-so:

1. every kept call executes cleanly against the enhanced gold on a freshly restored
   database, in sequence with the calls before it, and
2. every kept call leaves a cumulative state no earlier call has already produced.

Because each accepted call must produce a *new* state, the suite's distinct-state count is
its length, and `--min-distinct-states` and `--min-calls` bite together.

The model starts at `low` effort and escalates to `high` only once it has had to retry:
reading the enhanced procedure's branch structure needs the production model, but choosing
argument values is bounded search that the acceptance test above verifies for free.

This stage runs last, after S3 passes, so a record the gate drops never pays for it.
"""

from __future__ import annotations

from dataclasses import dataclass, field

from .. import prompts
from ...common import replies
from ...common.config import Config
from ...common.corpus import Task
from ...common.db import backend
from ...common.journal import Journal
from ...common.llm import Client
from ...common.plsql import signature


@dataclass
class Result:
    ok: bool
    status: str = ""
    detail: str = ""
    calls: list[str] = field(default_factory=list)
    generated: int = 0
    distinct_states: int = 0
    attempts: int = 0
    effort: str = ""
    create_error: str | None = None

    def summary(self) -> dict:
        """The `calls_meta` block of the emitted record (design 7)."""
        return {"generated": self.generated, "accepted": len(self.calls),
                "distinct_states": self.distinct_states, "attempts": self.attempts,
                "effort": self.effort}


def _prompt(task: Task, config: Config, *, modified_plsql: str, accepted: list[str],
            wanted: int, feedback: str) -> str:
    preamble = task.preamble
    return prompts.S4.format(
        dialect=prompts.DIALECT_NAMES[task.dialect],
        database=task.database,
        schema=task.schema_text,
        modified_plsql=modified_plsql,
        preamble_block=("" if not preamble
                        else prompts.S1_PREAMBLE.format(preamble="\n\n".join(preamble))),
        accepted_block=("" if not accepted
                        else prompts.S4_ACCEPTED.format(accepted="\n".join(accepted))),
        wanted=wanted,
        signature=signature(modified_plsql).text,
        feedback_block=("" if not feedback
                        else prompts.S4_FEEDBACK.format(feedback=feedback)),
    )


def _read_calls(text: str, limit: int) -> list[str]:
    parsed = replies.parse(text, ("calls",))
    raw = parsed.data.get("calls")
    if not isinstance(raw, list):
        raise ValueError("reply had no `calls` list")
    calls = [str(call).strip() for call in raw if str(call).strip()]
    if not calls:
        raise ValueError("reply contained no calls")
    return calls[:limit]


STABILISE_PASSES = 4


def _sift(trace):
    """Split one replay's outcomes into the calls to keep and the reasons for the rest."""
    seen = {trace.initial_state}
    kept: list[str] = []
    rejected: list[tuple[str, str]] = []
    for outcome in trace.outcomes:
        if not outcome.ok:
            rejected.append((outcome.call, f"failed to execute: {outcome.error}"))
            continue
        if outcome.state in seen:
            rejected.append((
                outcome.call,
                "left the database in a state an earlier call had already produced"
                if outcome.changed else "left the database state unchanged"))
            continue
        seen.add(outcome.state)
        kept.append(outcome.call)
    return kept, rejected


def _evaluate(task: Task, config: Config, modified_plsql: str,
              accepted: list[str], candidates: list[str]):
    """Replay accepted + candidates from a fresh database and split the candidates.

    The whole suite is replayed, not just the new calls: an accepted call's state depends
    on everything before it, and a candidate is only meaningful in that sequence.  The
    replay is cheap -- one rolled-back transaction on PostgreSQL, one schema rebuild on
    Oracle -- so correctness is bought at no real cost.

    Replayed *until the kept set stops changing*, which is the part that is easy to get
    wrong.  Dropping a call changes the starting state of every call after it, so a call
    kept alongside a rejected predecessor was judged in a sequence that will never run
    again: it may fail, or land on a duplicate state, once that predecessor is gone.  The
    suite is only sound when a replay of exactly the kept calls rejects none of them.
    """
    driver = backend(task.dialect)
    suite = accepted + candidates
    trace = driver.trace(task.database, task.preamble, modified_plsql, suite,
                         statement_timeout_ms=config.statement_timeout_ms)
    if not trace.ok:
        return trace, [], []

    kept, rejected = _sift(trace)
    for _ in range(STABILISE_PASSES):
        if len(kept) == len(suite):
            break
        suite = kept
        trace = driver.trace(task.database, task.preamble, modified_plsql, suite,
                             statement_timeout_ms=config.statement_timeout_ms)
        if not trace.ok:
            return trace, [], []
        kept, extra = _sift(trace)
        rejected.extend(extra)
    return trace, kept, rejected


def run(task: Task, client: Client, config: Config, journal: Journal, *,
        modified_plsql: str) -> Result:
    accepted: list[str] = []
    generated = 0
    feedback = ""
    create_error: str | None = None
    effort = config.s4_effort
    attempt = 0

    for attempt in range(1, config.max_call_attempts + 1):
        effort = config.effort_for_call_attempt(attempt)
        wanted = config.max_calls - len(accepted)
        reply = client.complete(
            _prompt(task, config, modified_plsql=modified_plsql, accepted=accepted,
                    wanted=wanted, feedback=feedback),
            effort=effort, label=f"s4.a{attempt}")

        try:
            candidates = _read_calls(reply.text, wanted)
        except ValueError as error:
            journal.call("s4", reply, label=f"attempt{attempt}", parsed=False)
            feedback = f"- your reply could not be read as the requested JSON: {error}"
            continue

        generated += len(candidates)
        trace, kept, rejected = _evaluate(task, config, modified_plsql,
                                          accepted, candidates)
        journal.call("s4", reply, label=f"attempt{attempt}", proposed=len(candidates),
                     kept=len(kept), create_error=trace.create_error)

        if not trace.ok:
            # The enhanced gold does not even create. No call can fix that, so stop
            # paying the model to try; the drop record carries the database's own error.
            create_error = trace.create_error
            journal.event("s4_create_failed", attempt=attempt, error=create_error)
            break

        accepted = kept
        journal.event("s4_attempt", attempt=attempt, accepted=len(accepted),
                      rejected=[reason for _, reason in rejected][:8])

        if len(accepted) >= config.min_calls:
            break
        if len(accepted) >= config.max_calls:
            break
        feedback = "\n".join(
            f"- `{call}` {reason}" for call, reason in rejected[:8]
        ) or "- your calls did not add enough distinct behaviour"

    result = Result(
        ok=False, calls=accepted, generated=generated,
        distinct_states=len(accepted), attempts=attempt, effort=effort,
        create_error=create_error,
    )
    if create_error:
        result.status = "call_suite_insufficient"
        result.detail = f"the enhanced procedure did not create: {create_error}"
        return result
    if len(accepted) < config.min_calls or len(accepted) < config.min_distinct_states:
        result.status = "call_suite_insufficient"
        result.detail = (f"{len(accepted)} accepted calls after {attempt} attempts "
                         f"(need {config.min_calls}, and "
                         f"{config.min_distinct_states} distinct states)")
        return result

    result.ok = True
    return result
