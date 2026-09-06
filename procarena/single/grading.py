"""How a finished single-turn task is graded (design 5).

A single-turn task does not have to be scoreable the moment it is built, but it does have
to carry a *clearly defined* EX pass/fail criterion, decided through `calls`.  This module
is that criterion, in one place, so grading never infers anything from the scenario name:
`task.json` carries a `grading` block, and everything here reads it.

    submission  "procedure"  the candidate is the complete procedure
                "diff"       the candidate is a structured diff against a material file,
                             applied by `single/diff.py` before anything is run
    checks      ["ex"]                        EX over the call suite, and nothing else
                ["ex", "component_usage"]     A5 only -- EX cannot tell a CALL from an
                                              inlined copy of the component's body
                ["ex", "performance"]         B2 only -- EX cannot tell the slow version
                                              from a faster one, so the candidate is timed
                                              against it (`grading.performance`)
"""

from __future__ import annotations

import json
import re
from dataclasses import dataclass, field

from ..common import ex, perf
from ..common.corpus import Task
from . import diff


@dataclass
class Result:
    correct: bool
    reason: str = ""
    checks: dict = field(default_factory=dict)    # check name -> passed
    procedure: str = ""
    metrics: dict = field(default_factory=dict)   # numbers behind a check (B2's timing)
    # Why it failed, in fields rather than in prose -- see `common/ex.Result.diagnosis`.
    # Every failing path fills it, not just the EX one, so a report can group *all*
    # failures by `kind` without having to parse `reason`.
    diagnosis: dict = field(default_factory=dict)


def task_for(record: dict) -> Task:
    """The corpus-shaped view a single-turn record needs to reach the database."""
    context = record.get("db_context") or {}
    payload = {"database": context.get("database", "")}
    for index, source in enumerate(context.get("preamble") or [], 1):
        payload[f"plsql{index}"] = source
    return Task(task_id=record.get("task_id", ""),
                dialect=context.get("dialect", ""),
                scenario=record.get("scenario", ""),
                index=0, source="", record=payload)


def instruction(grading: dict) -> str:
    """The output format the prompt must state, in the prompt writer's words."""
    if grading.get("submission") == "diff":
        against = grading.get("against", "the procedure supplied")
        return (f"a structured diff against `{against}`, as a single JSON object of the "
                f"form {{\"edits\": [{{\"line\": <1-based line in that file>, "
                f"\"old\": \"<the exact text of the line(s) being replaced>\", "
                f"\"new\": \"<what replaces them>\"}}]}}. `old` must match the file "
                f"exactly; `\"old\": \"\"` inserts before the line and `\"new\": \"\"` "
                f"deletes. Every `line` refers to the file as supplied, which is shown "
                f"to you with line numbers. Keep each edit local: `old` may span at most "
                f"8 lines, so replacing the whole file in one edit is not a submission.")
    # Deliberately *not* spelled out as "a PROCEDURE, not a FUNCTION".  Measured over six
    # register variants on A1, five of fifteen failures were `sp(...) is not a procedure`:
    # right name, right arity, right types, but `CREATE FUNCTION`, so `CALL` could not
    # resolve it.  Adding the reminder lifted A1 from 8/10 to 10/10 -- and that is the
    # argument against it.  The prompt already says "stored procedure"; a solver that
    # writes a function had the information and did not follow it, which is a wrong
    # answer rather than a gap in the task.  Contrast identifier folding
    # (`episode/prompts.FOLDING`), which *is* stated, because nothing in the task ever
    # told the solver the corpus quotes its identifiers.
    return "the complete stored procedure, and nothing else"


def normalise(record: dict, submission, materials: dict[str, str]) -> tuple[str, str]:
    """Turn a submission into a procedure, or explain why it is not one.

    A diff that does not apply is a failed submission, not a repair job: its anchors are
    quoted from a file the solver was handed, so matching them is part of the task.
    """
    grading = record.get("grading") or {}
    if grading.get("submission") != "diff":
        return str(submission), ""

    payload = submission
    if isinstance(payload, str):
        try:
            payload = json.loads(payload)
        except json.JSONDecodeError as error:
            return "", f"submission is not valid JSON: {error}"

    source = materials.get(grading.get("against", ""), "")
    if not source:
        return "", f"the file to diff against is missing: {grading.get('against')!r}"
    applied = diff.apply(source, payload)
    return (applied.text, "") if applied.ok else ("", applied.error)


def component_usage(procedure: str, components: list[str]) -> list[str]:
    """Components the candidate never calls. A5's one extra check, and nothing more."""
    from ..common.plsql import strip_noise
    clean = strip_noise(procedure)
    return [name for name in components
            if not re.search(rf"\bCALL\s+\"?{re.escape(name)}\"?", clean, re.I)]


def grade(record: dict, submission, materials: dict[str, str], *,
          statement_timeout_ms: int = 30000) -> Result:
    grading = record.get("grading") or {}
    procedure, problem = normalise(record, submission, materials)
    if problem:
        # Never reached the database: the reply was not a submission of the required
        # shape.  A protocol failure, not a wrong answer, and worth counting apart.
        return Result(False, f"submission rejected: {problem}",
                      {"submission": False},
                      diagnosis=ex.diagnosis("submission_rejected", problem))

    checks = {"submission": True}
    if "component_usage" in (grading.get("checks") or []):
        absent = component_usage(procedure, grading.get("components") or [])
        checks["component_usage"] = not absent
        if absent:
            return Result(False, "the candidate never calls: " + ", ".join(absent),
                          checks, procedure,
                          diagnosis=ex.diagnosis(
                              "component_unused",
                              "the candidate never calls: " + ", ".join(absent)))

    result = ex.evaluate(task_for(record), record["gold_plsql"], procedure,
                         record["calls"], statement_timeout_ms=statement_timeout_ms)
    checks["ex"] = result.correct
    if not result.correct or "performance" not in (grading.get("checks") or []):
        return Result(result.correct, result.reason, checks, procedure,
                      diagnosis=result.diagnosis)

    passed, reason, metrics = performance(record, procedure,
                                          statement_timeout_ms=statement_timeout_ms)
    checks["performance"] = passed
    return Result(passed, reason, checks, procedure, metrics,
                  diagnosis={} if passed else ex.diagnosis("performance", reason))


def performance(record: dict, procedure: str, *,
                statement_timeout_ms: int = 30000) -> tuple[bool, str, dict]:
    """B2's one extra check: the candidate beats the slow version it was handed.

    Gold, baseline and candidate are measured in one session on the same scaled data
    (`perf.compare`), so the three numbers are comparable with each other and with nothing
    else.  What passes is decided by `grading.performance.criterion` -- the clock, the
    backend's deterministic work counter, or both -- against `min_speedup`; everything
    measured is returned as metrics whether or not it passed, including the legacy
    `0.6 ** (candidate / gold)` score, which is reported and not graded on.
    """
    spec = (record.get("grading") or {}).get("performance") or {}
    baseline = str(spec.get("baseline_plsql") or "")
    if not baseline:
        return False, "the task carries no baseline procedure to time against", {}

    comparison = perf.compare(
        task_for(record),
        {"gold": record["gold_plsql"], "baseline": baseline, "candidate": procedure},
        record["calls"], scale_rows=int(spec.get("scale_rows") or 0),
        repeats=int(spec.get("repeats") or 4), statement_timeout_ms=statement_timeout_ms)
    gold, base, cand = comparison["gold"], comparison["baseline"], comparison["candidate"]
    speedup = perf.ratio(base.seconds, cand.seconds) if cand.ok else 0.0
    work_speedup = comparison.work_ratio("baseline", "candidate") if cand.ok else 0.0
    metrics = {
        "criterion": spec.get("criterion", "time"),
        "min_speedup": float(spec.get("min_speedup", 1.1)),
        "scale_rows": comparison.scale_rows, "repeats": comparison.repeats,
        "measure": comparison.measure,
        "seconds": {name: role.seconds for name, role in comparison.roles.items()},
        "work": {name: role.work for name, role in comparison.roles.items()},
        "speedup_vs_baseline": round(speedup, 4),
        "work_ratio_vs_baseline": round(work_speedup, 4),
        # Reported, never gated on: what a candidate must beat is the threshold the task
        # was built under and carries, and adding a second condition here would change
        # the bar without changing what the task promises.  These say how much to trust
        # the number above -- `spread` is each role's own repeat-to-repeat noise, and
        # `separated_from_baseline` whether the candidate's runs cleared the baseline's
        # outright rather than on the strength of two medians.
        "spread": {name: round(role.spread, 4)
                   for name, role in comparison.roles.items()},
        "separated_from_baseline": comparison.separated("baseline", "candidate"),
        "ratio_vs_gold": round(perf.ratio(cand.seconds, gold.seconds), 4) if cand.ok else None,
        "score_v1": round(perf.score_v1(cand.seconds, gold.seconds), 4) if cand.ok else 0.0,
        "scaled": gold.scaled,
        "same_state_as_gold": bool(cand.ok and cand.final_state == gold.final_state),
    }
    if not gold.ok:
        return False, f"the gold could not be timed: {gold.error}", metrics
    if not base.ok:
        return False, f"the baseline could not be timed: {base.error}", metrics
    if not cand.ok:
        return False, f"the candidate failed on scaled data: {cand.error}", metrics
    if cand.final_state != gold.final_state:
        return False, ("on scaled data the candidate ends in a different state from the "
                       "gold"), metrics

    threshold = metrics["min_speedup"]
    by_time, by_work = speedup >= threshold, work_speedup >= threshold
    criterion = metrics["criterion"]
    passed = {"time": by_time, "work": by_work, "both": by_time and by_work}.get(
        criterion, by_time)
    if passed:
        return True, "", metrics
    return False, (f"not faster enough: {speedup:.2f}x the baseline by the clock, "
                   f"{work_speedup:.2f}x by {comparison.measure or 'work'} "
                   f"(needs {threshold}x by {criterion})"), metrics


def reference_submission(record: dict) -> object:
    """What a perfect solver would send. `verify` submits it to prove the task is gradable."""
    hidden = (record.get("single_turn") or {}).get("hidden") or {}
    if (record.get("grading") or {}).get("submission") == "diff":
        return hidden.get("reference_diff")
    return record["gold_plsql"]
