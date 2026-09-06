"""`episode grade` under a thread pool: same answers, same order, same serialisation.

Grading is the one stage that is pure database work, so it is the one worth spreading.
Two properties have to hold for that to be safe: the file it writes must not depend on
completion order, and two graders must never share one database on one instance -- an
episode's grade runs two whole traces against `public`, and two of those on one database
would block each other on the same rows.
"""

from __future__ import annotations

import json
import pytest
import re
import pathlib
import threading
import time

from procarena.episode import grade as grade_module
from procarena.single import grading


class _Task:
    def __init__(self, database: str, dialect: str = "postgres"):
        self.dialect = dialect
        self.db_context = {"database": database, "dialect": dialect}
        self.grading = {"submission": "procedure", "checks": ["ex"]}
        self.materials: dict = {}
        self.record: dict = {}


def _run_dir(tmp_path, tasks):
    root = tmp_path / "ep"
    for task_id in tasks:
        folder = root / "tasks" / task_id
        folder.mkdir(parents=True)
        (folder / "episode.json").write_text(json.dumps(
            {"task_id": task_id, "scenario": task_id.split("_")[1], "submitted": True}))
        (folder / "submission.txt").write_text("CREATE PROCEDURE sp() ...")
    return root


def _patch(monkeypatch, databases, on_grade=None):
    monkeypatch.setattr(grade_module.task_module, "load",
                        lambda run, task_id, **kw: _Task(databases[task_id]))
    monkeypatch.setattr(grade_module, "_endpoint",
                        lambda task: ("postgres", 5432, task.db_context["database"]))

    def fake_grade(record, submission, materials, **kw):
        if on_grade is not None:
            on_grade()
        return grading.Result(correct=True, reason="", checks={"ex": True})

    monkeypatch.setattr(grading, "grade", fake_grade)


def test_results_are_sorted_by_task_id_not_by_completion(tmp_path, monkeypatch):
    tasks = [f"postgres_b1_{index:03d}" for index in range(12)]
    databases = {task_id: f"db_{index}" for index, task_id in enumerate(tasks)}
    _patch(monkeypatch, databases)

    summary = grade_module.grade_run(_run_dir(tmp_path, tasks), "src",
                                     stage="single", workers=8)
    ids = [item["task_id"] for item in summary["results"]]
    assert ids == sorted(ids) == tasks
    assert summary["episodes"] == 12 and summary["passed"] == 12


def test_grades_json_is_written_in_that_order(tmp_path, monkeypatch):
    tasks = [f"postgres_c2_{index:03d}" for index in range(6)]
    databases = {task_id: f"db_{index}" for index, task_id in enumerate(tasks)}
    _patch(monkeypatch, databases)

    root = _run_dir(tmp_path, tasks)
    grade_module.grade_run(root, "src", stage="single", workers=6)
    written = json.loads((root / "grades.json").read_text())
    assert [item["task_id"] for item in written["results"]] == tasks


def test_two_graders_never_share_one_database_on_one_instance(tmp_path, monkeypatch):
    """Every task here is on the SAME database, so none may overlap."""
    tasks = [f"postgres_b1_{index:03d}" for index in range(6)]
    databases = dict.fromkeys(tasks, "restaurant_1")

    live = 0
    peak = 0
    guard = threading.Lock()

    def on_grade():
        nonlocal live, peak
        with guard:
            live += 1
            peak = max(peak, live)
        time.sleep(0.02)
        with guard:
            live -= 1

    _patch(monkeypatch, databases, on_grade=on_grade)
    grade_module.grade_run(_run_dir(tmp_path, tasks), "src", stage="single", workers=6)
    assert peak == 1


def test_different_databases_do_overlap(tmp_path, monkeypatch):
    """The counterpart: the lock is per database, not a global one."""
    tasks = [f"postgres_b1_{index:03d}" for index in range(6)]
    databases = {task_id: f"db_{index}" for index, task_id in enumerate(tasks)}

    live = 0
    peak = 0
    guard = threading.Lock()

    def on_grade():
        nonlocal live, peak
        with guard:
            live += 1
            peak = max(peak, live)
        time.sleep(0.05)
        with guard:
            live -= 1

    _patch(monkeypatch, databases, on_grade=on_grade)
    grade_module.grade_run(_run_dir(tmp_path, tasks), "src", stage="single", workers=6)
    assert peak > 1


def test_an_unsubmitted_episode_never_reaches_the_database(tmp_path, monkeypatch):
    root = tmp_path / "ep"
    folder = root / "tasks" / "postgres_b1_000"
    folder.mkdir(parents=True)
    (folder / "episode.json").write_text(json.dumps(
        {"task_id": "postgres_b1_000", "scenario": "b1", "submitted": False}))

    def explode(*args, **kwargs):
        raise AssertionError("a task with no submission must not be loaded or graded")

    monkeypatch.setattr(grade_module.task_module, "load", explode)
    monkeypatch.setattr(grading, "grade", explode)

    summary = grade_module.grade_run(root, "src", stage="single", workers=4)
    assert summary["results"] == [{"task_id": "postgres_b1_000", "scenario": "b1",
                                   "correct": False, "reason": "no submission",
                                   "diagnosis": {
                                       "kind": "no_submission",
                                       "message": "the episode ended without a "
                                                  "submission"},
                                   "attribution": "impl", "recovered": 0,
                                   "oracle_size": 0}]


def test_one_ungradable_task_does_not_take_the_run_with_it(tmp_path, monkeypatch):
    """A grader that dies costs one row, not the scenario.

    The exception used to propagate out of `future.result()`, so `grades.json` was never
    written and every task that *had* been graded was lost with it -- on a 120-task
    scenario that is two hours of episodes thrown away because one connection dropped.
    """
    root = tmp_path / "ep"
    for task_id, submitted in (("postgres_b1_000", True), ("postgres_b1_001", False)):
        folder = root / "tasks" / task_id
        folder.mkdir(parents=True)
        (folder / "episode.json").write_text(json.dumps(
            {"task_id": task_id, "scenario": "b1", "submitted": submitted}))
        if submitted:
            (folder / "submission.txt").write_text("CREATE PROCEDURE sp() ...")

    def explode(*args, **kwargs):
        raise RuntimeError("connection reset")

    monkeypatch.setattr(grade_module.task_module, "load", explode)

    summary = grade_module.grade_run(root, "src", stage="single", workers=2)

    assert (root / "grades.json").is_file()
    assert len(summary["results"]) == 2
    assert summary["passed"] == 0

    rows = {item["task_id"]: item for item in summary["results"]}
    broken = rows["postgres_b1_000"]
    assert broken["correct"] is False, "an ungradable task is never a pass"
    assert broken["diagnosis"]["kind"] == "grader_error"
    assert "connection reset" in broken["diagnosis"]["message"]
    # The stack is in the message too -- an exception with no stack is a dead end.
    assert "Traceback" in broken["diagnosis"]["message"]
    # Two keys and no more: everything else is derivable from the text.
    assert set(broken["diagnosis"]) == {"kind", "message"}

    # The task that never submitted is still judged from its record alone.
    assert rows["postgres_b1_001"]["diagnosis"]["kind"] == "no_submission"


def test_every_failing_verdict_carries_a_diagnosis_kind():
    """No failure path may leave `diagnosis` empty.

    `kind` is what a report groups by; a branch that forgets it produces a row that
    silently drops out of every count.  These are the kinds the graders can emit -- add
    to the set when a new branch is added, so the omission is caught here.
    """
    from procarena.common import ex
    from procarena.single import grading as grading_module

    known = {"gold_uncreatable", "create_failed", "call_failed", "state_differs",
             "trace_incomplete", "submission_rejected", "component_unused",
             "performance", "no_submission", "grader_error"}
    emitted = set()
    for module in (ex, grading_module, grade_module):
        source = pathlib.Path(module.__file__).read_text(encoding="utf-8")
        # Everything now goes through `ex.diagnosis(kind, message, ...)`.
        emitted |= set(re.findall(r'diagnosis\(\s*\n?\s*"(\w+)"', source))
    unknown = emitted - known
    assert not unknown, f"new diagnosis kind(s) with no test: {sorted(unknown)}"
    assert emitted == known, f"missing from the code: {sorted(known - emitted)}"


def test_every_diagnosis_carries_a_non_empty_message():
    """`message` is the one key an analysis may rely on.

    `kind` is a hint and the set of kinds will grow; `message` is the contract. A branch
    that leaves it empty produces a row that is invisible to anything grouping on text,
    so `ex.diagnosis` refuses to build one -- this pins that refusal.
    """
    from procarena.common import ex

    assert ex.diagnosis("k", "boom")["message"] == "boom"
    assert ex.diagnosis("k", "  boom  ")["message"] == "boom"
    for empty in ("", "   ", None):
        with pytest.raises(ValueError):
            ex.diagnosis("k", empty)


def test_a_short_candidate_trace_is_never_a_pass():
    """Two traces of different lengths must not compare as equal on a common prefix.

    `zip` would stop at the shorter one and fall through to the pass at the bottom of
    `evaluate` -- a false pass, the one wrong answer EX must never give.
    """
    from procarena.common import ex
    from procarena.common.db.base import CallOutcome, Trace

    def trace(count):
        return Trace(outcomes=[CallOutcome(i, f"CALL sp({i});", True, "", "same", False,
                                           {"t": "h"}) for i in range(count)])

    class Driver:
        def __init__(self):
            self.calls = 0

        def trace(self, *args, **kwargs):
            self.calls += 1
            return trace(4 if self.calls == 1 else 2)

    original = ex.backend
    ex.backend = lambda dialect: Driver()
    try:
        result = ex.evaluate(_FakeTask(), "gold", "candidate", ["a", "b", "c", "d"])
    finally:
        ex.backend = original

    assert result.correct is False
    assert result.diagnosis["kind"] == "trace_incomplete"
    assert result.diagnosis["message"]


class _FakeTask:
    dialect = "postgres"
    database = "db"
    preamble: list = []


def test_error_codes_reads_both_dialects():
    """One field for three formats, because nothing else about them agrees.

    PostgreSQL puts a SQLSTATE in brackets at the front; Oracle puts an ORA-/PLS- number
    *inside* the sentence, and a compile failure legitimately reports several at once.
    A message with no code is not an error here -- `message` still carries the full text,
    and losing the row to a regex would be worse than losing the code.
    """
    from procarena.common.ex import error_codes

    assert error_codes('[42703] column "owner" does not exist') == ["42703"]
    assert error_codes("DatabaseError: ORA-00942: table or view does not exist") \
        == ["ORA-00942"]
    assert error_codes("line 5:12 PLS-00103: Encountered the symbol; "
                       "line 7:1 PLS-00201: identifier must be declared") \
        == ["PLS-00103", "PLS-00201"]
    # No code, and no exception either.
    assert error_codes("schema rebuild failed: RuntimeError: boom") == []
    assert error_codes("") == []
    assert error_codes(None) == []


def test_oracle_traces_stay_comparable_with_postgres_ones():
    """The structural assumptions `evaluate` makes must hold for both drivers.

    Both must append exactly one `CallOutcome` per call whatever happens to it, and both
    must fill its per-table hashes -- the first is what keeps `trace_incomplete` from
    firing on a healthy run, the second is what lets a state mismatch name a table.
    Checked by reading the drivers rather than by connecting, because the Oracle corpus
    does not exist yet; when it does, this is the assumption to re-check first.
    """
    import ast

    for name in ("postgres", "oracle"):
        source = pathlib.Path(
            f"procarena/common/db/{name}.py").read_text(encoding="utf-8")
        tree = ast.parse(source)
        trace = next(n for n in ast.walk(tree)
                     if isinstance(n, ast.FunctionDef) and n.name == "trace")
        appends = [n for n in ast.walk(trace)
                   if isinstance(n, ast.Call)
                   and isinstance(n.func, ast.Attribute)
                   and n.func.attr == "append"]
        assert appends, f"{name}.trace never appends an outcome"
        for call in appends:
            built = call.args[0]
            assert isinstance(built, ast.Call) and built.func.id == "CallOutcome", name
            assert len(built.args) >= 7, (
                f"{name}.trace appends a CallOutcome without per-table hashes; "
                f"a state mismatch there could not name a table")
