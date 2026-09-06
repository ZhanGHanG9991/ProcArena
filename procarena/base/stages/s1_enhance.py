"""S1 -- difficulty enhancement (design 2).

Two rounds, one new rule each, each round extending the procedure the previous round
produced so the rules compose instead of sitting side by side.  Both gates are mechanical
and run per round:

* **G0, signature frozen.** A hard failure with no retry.  Re-asking a model that just
  rewrote the parameter list is a full-price Pro call for a second deterministic refusal,
  and a drifted signature invalidates the call suite anyway.
* **G1, complexity gain.** Retried with the per-axis detail as feedback, because unlike G0
  this is something a second attempt can actually fix.

`--max-round-attempts` bounds the retries; exhausting it drops the record.
"""

from __future__ import annotations

from dataclasses import dataclass, field

from .. import prompts
from ...common import replies
from ...common.config import Config
from ...common.corpus import Task
from ...common.journal import Journal
from ...common.llm import Client
from ...common.db import backend
from ...common.plsql import SignatureError, complexity, gain, signature


@dataclass
class Round:
    round: int
    new_rule: str
    modified_plsql: str
    attempts: int
    complexity_before: dict
    complexity_after: dict


@dataclass
class Result:
    ok: bool
    status: str = ""
    detail: str = ""
    modified_plsql: str = ""
    rounds: list[Round] = field(default_factory=list)

    @property
    def rules(self) -> list[str]:
        return [item.new_rule for item in self.rounds]


def _execution_failure(task: Task, config: Config, candidate: str) -> str:
    """Why the candidate procedure cannot run, or "" if it can.

    Executed against the record's ORIGINAL call suite, which is a mechanical smoke test
    and not a leak: the suite is never shown to the model, and nothing here compares
    against expected results.  A single call that runs cleanly is enough -- a new rule may
    legitimately reject some of the original inputs, but a gold that fails on every one of
    them is broken, not strict.
    """
    calls = [str(call) for call in (task.record.get("call") or [])][:3]
    driver = backend(task.dialect)
    trace = driver.trace(task.database, task.preamble, candidate, calls,
                         statement_timeout_ms=config.statement_timeout_ms)
    if trace.create_error:
        return trace.create_error
    if calls and all(not outcome.ok for outcome in trace.outcomes):
        return next(outcome.error for outcome in trace.outcomes if not outcome.ok)
    return ""


def _prompt(task: Task, config: Config, *, index: int, current: str,
            frozen: str, feedback: str) -> str:
    preamble = task.preamble
    return prompts.S1.format(
        dialect=prompts.DIALECT_NAMES[task.dialect],
        database=task.database,
        schema=task.schema_text,
        text=task.text,
        original_plsql=task.plsql,
        current_block=("" if index == 1
                       else prompts.S1_CURRENT.format(current_plsql=current)),
        preamble_block=("" if not preamble
                        else prompts.S1_PREAMBLE.format(preamble="\n\n".join(preamble))),
        round=index,
        rounds=config.rounds,
        extend_phrase="" if index == 1 else ", extending the version above",
        signature=frozen,
        determinism=prompts._DETERMINISM,
        dialect_notes=prompts.DIALECT_NOTES.get(task.dialect, ""),
        feedback_block=("" if not feedback
                        else prompts.S1_FEEDBACK.format(feedback=feedback)),
    )


def run(task: Task, client: Client, config: Config, journal: Journal) -> Result:
    try:
        frozen = signature(task.plsql)
    except SignatureError as error:
        return Result(False, "unparseable_signature", str(error))

    current = task.plsql
    result = Result(True, modified_plsql=current)

    for index in range(1, config.rounds + 1):
        feedback = ""
        accepted: Round | None = None

        for attempt in range(1, config.max_round_attempts + 1):
            reply = client.complete(
                _prompt(task, config, index=index, current=current,
                        frozen=frozen.text, feedback=feedback),
                effort=config.s1_effort, label=f"s1.r{index}.a{attempt}")
            journal.call("s1", reply, label=f"round{index}", attempt=attempt)

            try:
                parsed = replies.parse(reply.text, ("round", "new_rule", "modified_plsql"))
                rule = replies.require(parsed, "new_rule")
                candidate = replies.require(parsed, "modified_plsql")
            except ValueError as error:
                feedback = f"Your reply could not be read as the requested JSON: {error}"
                journal.event("s1_reject", round=index, attempt=attempt,
                              gate="parse", reason=str(error))
                continue

            # G0 -- signature frozen. Hard failure, no retry (design 2.3).
            try:
                if signature(candidate) != frozen:
                    journal.event("s1_reject", round=index, attempt=attempt, gate="G0",
                                  reason=f"{frozen.text} -> {signature(candidate).text}")
                    return Result(False, "signature_drift",
                                  f"round {index}: {frozen.text} became "
                                  f"{signature(candidate).text}", current, result.rounds)
            except SignatureError as error:
                journal.event("s1_reject", round=index, attempt=attempt, gate="G0",
                              reason=str(error))
                return Result(False, "signature_drift",
                              f"round {index}: {error}", current, result.rounds)

            # G1 -- complexity gain. Retried with feedback (design 2.3).
            verdict = gain(current, candidate)
            if not verdict.accepted:
                feedback = (
                    f"{verdict.reason()}. The rule you add must make the procedure "
                    "strictly more complex on at least one of writes, branches, loops, "
                    "cursors, exception handlers, predicate terms or declared variables, "
                    "and must not reduce any of them. Keep everything the procedure "
                    "already does and add to it."
                )
                journal.event("s1_reject", round=index, attempt=attempt, gate="G1",
                              risen=list(verdict.risen), fallen=list(verdict.fallen))
                continue

            # Optional, off by default: does the accepted procedure actually run?
            # G0 reads the signature and G1 counts keywords; neither can see a procedure
            # that creates cleanly and then fails on every call, which is what a lost
            # identifier quote produces. Enabled with --verify-gold.
            if config.verify_gold:
                broken = _execution_failure(task, config, candidate)
                if broken:
                    feedback = (
                        f"The procedure you produced does not run. The database "
                        f"reported: {broken}\nFix it and keep the rule."
                    )
                    journal.event("s1_reject", round=index, attempt=attempt,
                                  gate="execution", reason=broken[:400])
                    continue

            accepted = Round(index, rule, candidate, attempt,
                             verdict.before, verdict.after)
            journal.event("s1_accept", round=index, attempt=attempt,
                          risen=list(verdict.risen), complexity=verdict.after)
            break

        if accepted is None:
            return Result(False, "no_complexity_gain",
                          f"round {index} exhausted {config.max_round_attempts} attempts",
                          current, result.rounds)

        result.rounds.append(accepted)
        current = accepted.modified_plsql

    result.modified_plsql = current
    return result


def overall_complexity(task: Task, result: Result) -> dict:
    """Before/after over the whole stage, for the emitted record (design 7)."""
    return {"before": complexity(task.plsql), "after": complexity(result.modified_plsql)}
