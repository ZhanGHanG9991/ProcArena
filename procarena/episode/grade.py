"""EX over a finished episode run, and nothing more.

This is not scoring.  benchmark-design 7 defers the aggregate metric to a design shared
with single-turn, and this command answers only the per-episode question that design will
be built on: did what the solver submitted leave the database in the same state as the
gold, over the task's own call suite?

It is one call into `single/grading.grade`, which reads a multi-turn record correctly
without changes -- `db_context`, `gold_plsql`, `calls` and `grading` are carried through
from the single-turn parent byte-identically, which is exactly what multi-turn design 2.1
promised and this is the first thing to actually depend on it.

One join does happen here: failure attribution (paper 2.2).  A failed episode is a
*specification* error when the solver never recovered the full oracle (recovered <
oracle_size -- it was working from wrong or incomplete requirements) and an
*implementation* error when it had everything and still missed.  Both inputs already sit
in `episode.json`; this is where they meet the EX verdict, so `grades.json` is the one
file downstream readers (viz, analysis) need.

**This is the one stage that is purely database work** -- it makes no model call at all --
so unlike construction it is worth spreading over workers and instances.  Two graders may
run at once unless they would touch the same database *on the same server*: an episode's
grade runs two whole traces against `public`, and two of those on one database would block
each other on the same rows.  With `PROCARENA_PG_PORTS` naming several instances a thread is
pinned to one of them (`common/db/endpoints`), so the same corpus database on two servers
is two different keys and grades concurrently.
"""

from __future__ import annotations

import json
import traceback
import threading
from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from pathlib import Path

from ..common import ex
from ..single import grading
from . import task as task_module


@contextmanager
def _unlocked():
    yield


def _locks():
    """A key -> semaphore table, created on demand and shared across the pool."""
    table: dict = {}
    guard = threading.Lock()

    def lock_for(key):
        with guard:
            if key not in table:
                table[key] = threading.Semaphore(1)
            return table[key]

    return lock_for


def _endpoint(task) -> tuple:
    """What two graders must not share: one database on one server.

    The port is resolved *inside the worker thread*, which is also what pins that thread
    to its instance, so this must not be hoisted out of the worker.
    """
    from ..common.db import backend

    settings = getattr(backend(task.dialect), "config", dict)() or {}
    return (task.dialect, settings.get("port", 0), task.db_context.get("database", ""))


def grade_run(run_dir: Path, source_run: str, *, statement_timeout_ms: int = 30000,
              stage: str = "multi", workers: int = 1) -> dict:
    episodes = []
    for directory in sorted((run_dir / "tasks").iterdir()):
        episode = directory / "episode.json"
        if not episode.is_file():
            continue
        episodes.append(json.loads(episode.read_text(encoding="utf-8")))

    lock_for = _locks()
    with ThreadPoolExecutor(max_workers=max(1, workers)) as pool:
        futures = [pool.submit(_graded, record, run_dir, source_run,
                               statement_timeout_ms=statement_timeout_ms,
                               stage=stage, lock_for=lock_for)
                   for record in episodes]
        results = [future.result() for future in futures]

    # Completion order is nondeterministic and `grades.json` is compared across runs.
    results.sort(key=lambda item: item["task_id"])

    passed = sum(1 for item in results if item["correct"])
    summary = {"run": run_dir.name, "stage": stage, "source_run": source_run,
               "episodes": len(results), "passed": passed,
               "performance": performance_summary(results),
               "results": results}
    (run_dir / "grades.json").write_text(json.dumps(summary, indent=1), encoding="utf-8")

    # The same row beside the episode it grades.  `grades.json` is the file a report
    # reads, but a task directory that carries the transcript and the submission and not
    # the verdict is a directory you cannot hand to anyone on its own -- and the verdict
    # is where `diagnosis` says what the database made of the submission.
    for item in results:
        folder = run_dir / "tasks" / item["task_id"]
        if folder.is_dir():
            (folder / "grade.json").write_text(json.dumps(item, indent=1) + "\n",
                                               encoding="utf-8")
    return summary


def performance_summary(results: list) -> dict:
    """B2's numbers across a run: EX and the performance check pulled apart, and the
    means of what the timing measured.  Empty when the run has no B2 episode."""
    timed = [item for item in results if item.get("metrics")]
    if not timed:
        return {}
    checks = [item.get("checks") or {} for item in results
              if item.get("scenario") == "b2"]
    def mean(key):
        values = [item["metrics"][key] for item in timed
                  if isinstance(item["metrics"].get(key), (int, float))]
        return round(sum(values) / len(values), 4) if values else None
    return {
        "episodes": len(checks),
        "ex_passed": sum(1 for check in checks if check.get("ex")),
        "performance_passed": sum(1 for check in checks if check.get("performance")),
        "both_passed": sum(1 for check in checks
                           if check.get("ex") and check.get("performance")),
        "mean_speedup_vs_baseline": mean("speedup_vs_baseline"),
        "mean_work_ratio_vs_baseline": mean("work_ratio_vs_baseline"),
        "mean_ratio_vs_gold": mean("ratio_vs_gold"),
        "mean_score_v1": mean("score_v1"),
    }


def attribution(record: dict, correct: bool) -> str | None:
    """spec / impl, for a failed episode; None for a passed one.

    `spec` -- the recovery ledger is short of the oracle, so the solver was writing
    against wrong or incomplete requirements.  `impl` -- information was complete
    (or there was nothing to recover: single-turn, or an empty oracle) and the code
    is still wrong.  A no-submission episode gets the same test: giving up with the
    oracle unrecovered is a specification failure, giving up with it in hand is not.
    """
    if correct:
        return None
    oracle_size = record.get("oracle_size") or 0
    recovered = record.get("recovered") or 0
    return "spec" if recovered < oracle_size else "impl"


def _recovery_fields(record: dict, correct: bool) -> dict:
    """The attribution and the two numbers it was read off -- copied, not derived,
    so grades.json stands on its own."""
    return {"attribution": attribution(record, correct),
            "recovered": record.get("recovered") or 0,
            "oracle_size": record.get("oracle_size") or 0}


def _graded(record: dict, run_dir: Path, source_run: str, **kwargs) -> dict:
    """`grade_one`, with a failure to grade recorded instead of raised.

    One task that cannot be graded used to take the whole scenario with it: the exception
    propagated out of `future.result()`, `grades.json` was never written, and the hundred
    tasks that *had* been graded were lost with it.  A grader that dies on a lost
    connection or a corrupt record should cost one row, not the run.

    The row is a **failure**, never a pass -- an ungradable task is not a correct one --
    and it carries the exception verbatim so the cause is in the file rather than only in
    a terminal that has since scrolled away.  `kind` is `grader_error`, which is
    deliberately *not* one of the verdicts the database can produce: anything counting
    error families can tell "the submission was wrong" from "we failed to find out".
    """
    task_id = record.get("task_id", "")
    try:
        return grade_one(record, run_dir, source_run, task_id, **kwargs)
    except Exception as error:                                   # noqa: BLE001
        return {"task_id": task_id, "scenario": record.get("scenario", ""),
                "correct": False,
                "reason": f"grading failed: {type(error).__name__}: {error}",
                "checks": {}, "metrics": {},
                # The traceback goes in too: an exception with no stack is a dead
                # end, and this is the only place it is written down.
                "diagnosis": ex.diagnosis(
                    "grader_error",
                    f"{type(error).__name__}: {error}\n"
                    f"{traceback.format_exc()[-2000:]}"),
                **_recovery_fields(record, False)}


def grade_one(record: dict, run_dir: Path, source_run: str, task_id: str, *,
              statement_timeout_ms: int = 30000, stage: str = "multi",
              lock_for=None) -> dict:
    directory = run_dir / "tasks" / task_id
    if not record.get("submitted"):
        # No submission is decided from the record alone, so it never takes a database.
        return {"task_id": task_id, "scenario": record.get("scenario", ""),
                "correct": False, "reason": "no submission",
                "diagnosis": ex.diagnosis(
                    "no_submission",
                    "the episode ended without a submission"
                    + (f" (termination: {record['termination']})"
                       if record.get("termination") else "")),
                **_recovery_fields(record, False)}

    task = task_module.load(source_run, task_id, with_parent=False, stage=stage)
    form = (task.grading or {}).get("submission", "procedure")
    name = "submission.json" if form == "diff" else "submission.txt"
    submission = (directory / name).read_text(encoding="utf-8")

    held = _unlocked() if lock_for is None else lock_for(_endpoint(task))
    with held:
        result = grading.grade(task.record, submission, task.materials,
                               statement_timeout_ms=statement_timeout_ms)
    return {"task_id": task_id, "scenario": record.get("scenario", ""),
            "correct": result.correct, "reason": result.reason,
            "checks": result.checks, "metrics": result.metrics,
            # Only on a failure: a passing task has nothing to diagnose, and an empty
            # key on 500 passing rows is noise in every file that reads them.
            **({} if result.correct else {"diagnosis": result.diagnosis}),
            **_recovery_fields(record, result.correct)}
