"""EX -- the grading semantics a finished base task is graded under (design 6).

A candidate is correct iff, for every call in the regenerated suite, the database state
after running the candidate is identical to the state after running the gold, both from
the same freshly restored database.

The builder does not grade anything, so nothing in the pipeline calls this on the hot
path.  It is here because it is the definition the whole pipeline exists to serve, and
because it is the only way to check a finished base task is *gradable*: replaying the gold
against itself must come out correct, and it does not if the enhanced gold turned out to
be non-deterministic.  `procarena.cli base verify` does exactly that over a finished run.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field

from .corpus import Task
from .db import backend


@dataclass
class Result:
    correct: bool
    mismatch_at: int | None = None       # 0-based index of the first differing call
    reason: str = ""
    gold_states: list[str] = field(default_factory=list)
    candidate_states: list[str] = field(default_factory=list)
    # Why it failed, in fields rather than in prose.  `reason` stays the sentence a human
    # reads; this is what a report groups by, so that "how many failures were syntax and
    # how many were wrong answers" is a `Counter` over a key and not a regex over English.
    diagnosis: dict = field(default_factory=dict)


def diagnosis(kind: str, message: str, **extra) -> dict:
    """Every diagnosis is built here, so its contract holds by construction.

    The contract is deliberately small, because the thing reading it is an analysis
    someone writes later and the thing writing it is a branch someone adds later:

    * **`message` is always present and never empty.**  It is the most specific raw text
      the failure produced -- a driver's error where there was one, and a plain statement
      of what was compared where there was not.  Anything that wants to classify failures
      can work off this one key and ignore the rest.
    * **`kind` is a hint, not a closed set.**  It says which check gave up, which is a
      fact about the grader rather than an interpretation of the error, and **new kinds
      will appear** as branches are added.  Code that switches on it must have an `else`.
    Nothing else is stored.  Everything a caller might want -- the driver's error code,
    which call failed, which tables disagreed -- is *in* the message, and duplicating it
    into fields would only create a second thing to keep in step with the first.
    `error_codes()` is here for whoever wants the codes back out; it reads the same text.
    """
    text = (message or "").strip()
    if not text:
        raise ValueError(f"diagnosis({kind!r}) needs a message; an empty one makes the "
                         f"row invisible to anything grouping on it")
    return {"kind": kind, "message": text, **extra}


_CODES = (
    # PostgreSQL: psycopg's SQLSTATE, put in brackets at the front by `db/postgres._error`.
    re.compile(r"\[([0-9A-Za-z]{5})\]"),
    # Oracle: the ORA-/PLS- number, which arrives *inside* the message rather than in
    # front of it -- `db/oracle` formats runtime errors as "DatabaseError: ORA-00942: …"
    # and compile errors as "line 5:12 PLS-00103: …", several joined by "; ".
    re.compile(r"\b((?:ORA|PLS|TNS)-\d{3,5})\b"),
)


def error_codes(error: str) -> list[str]:
    """Every distinct error code in a driver's message, most significant first.

    Split out of the text because the code is what an analysis groups by, and the three
    dialect formats agree on nothing else: `[42601]`, `ORA-00942`, `PLS-00103`.  An
    Oracle compile failure legitimately reports several at once, so this returns a list
    and the caller keeps the first as the headline.

    A message with no recognisable code returns `[]` -- and that is fine, because
    `message` always carries the full text.  Never raise here: an unparseable error is
    still an error, and losing the row to a regex would be worse than losing the code.
    """
    found: list[str] = []
    for pattern in _CODES:
        for match in pattern.findall(error or ""):
            if match not in found:
                found.append(match)
    return found


def _differing_tables(left, right) -> list[str]:
    """Which tables the two runs disagree about.

    Per-table hashes are already computed for every call (`db/base.CallOutcome.tables`),
    so naming the tables costs nothing and is the granularity a bug report is allowed to
    reach -- `db/base.py` says so in as many words.  The rows themselves stay out: they
    are the answer key, and a grade file is not the place for it.
    """
    names = sorted(set(left or {}) | set(right or {}))
    return [name for name in names if (left or {}).get(name) != (right or {}).get(name)]


def evaluate(task: Task, gold: str, candidate: str, calls: list[str], *,
             statement_timeout_ms: int = 30000) -> Result:
    driver = backend(task.dialect)

    gold_trace = driver.trace(task.database, task.preamble, gold, calls,
                              statement_timeout_ms=statement_timeout_ms)
    if not gold_trace.ok:
        # Not the candidate's fault, and a run with any of these is reporting on itself
        # rather than on the system under test.
        return Result(False, reason=f"gold did not create: {gold_trace.create_error}",
                      diagnosis=diagnosis("gold_uncreatable",
                                          gold_trace.create_error or "unknown"))

    candidate_trace = driver.trace(task.database, task.preamble, candidate, calls,
                                   statement_timeout_ms=statement_timeout_ms)
    if not candidate_trace.ok:
        return Result(False, reason=f"candidate did not create: "
                                    f"{candidate_trace.create_error}",
                      diagnosis=diagnosis("create_failed",
                                          candidate_trace.create_error or "unknown"))

    # Two traces of different lengths would make `zip` compare a common prefix and fall
    # through to the pass at the bottom -- a **false pass**, which is the one kind of
    # wrong answer this function must never give.  Both drivers append one outcome per
    # call whether it succeeded or not, so this cannot happen today; it is here because
    # the cost of being wrong is silent and the cost of the check is one comparison.
    if len(gold_trace.outcomes) != len(candidate_trace.outcomes):
        return Result(False, reason="the two runs produced different numbers of calls",
                      gold_states=gold_trace.states,
                      candidate_states=candidate_trace.states,
                      diagnosis=diagnosis(
                          "trace_incomplete",
                          f"gold ran {len(gold_trace.outcomes)} call(s) and the candidate "
                          f"{len(candidate_trace.outcomes)}; they are not comparable"))

    result = Result(True, gold_states=gold_trace.states,
                    candidate_states=candidate_trace.states)
    for index, (left, right) in enumerate(zip(gold_trace.outcomes,
                                              candidate_trace.outcomes)):
        if not right.ok and left.ok:
            return Result(False, index, f"candidate failed on call {index + 1}: "
                                        f"{right.error}",
                          gold_trace.states, candidate_trace.states,
                          diagnosis("call_failed",
                                    f"call {index + 1}/{len(candidate_trace.outcomes)} "
                                    f"{right.call} -- {right.error or 'unknown'}"))
        if left.state != right.state:
            differing = _differing_tables(left.tables, right.tables)
            where = ", ".join(differing) if differing else "no table could be named"
            return Result(False, index, f"database state differs after call {index + 1}",
                          gold_trace.states, candidate_trace.states,
                          # Naming the tables is the whole of what a state mismatch can
                          # say: a wrong WHERE shows up as one, a wrong branch as
                          # several.  The rows stay out -- they are the answer key.
                          diagnosis("state_differs",
                                    f"call {index + 1}/{len(candidate_trace.outcomes)} "
                                    f"{right.call} -- database state differs; "
                                    f"differing table(s): {where}"))
    return result


def self_check(task: Task, gold: str, calls: list[str], *,
               statement_timeout_ms: int = 30000) -> Result:
    """Grade the gold against itself.

    This must always pass, and it is not a tautology: the two runs are independent
    restores, so a gold that reads the clock, uses a random value or depends on physical
    row order fails here.  It is the cheapest possible check that a base task can be
    graded at all.
    """
    return evaluate(task, gold, gold, calls,
                    statement_timeout_ms=statement_timeout_ms)
