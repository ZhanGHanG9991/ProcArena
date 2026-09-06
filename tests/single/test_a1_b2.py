"""A1's contract and B2's gates and criterion, without a model or a database.

A1 no longer frames the well-rounded prompt and hands it over; it runs T3 like every other
scenario, so what can go wrong has moved.  The risk now is *subtraction*: A1 has no
material file, so a fact dropped from its request is a fact gone from the task entirely,
and its contract has to say so.  B2's mechanical halves -- the busy-loop gate, the scale
ladder, the performance criterion -- are what decide a record, so they are pinned here
against fabricated timings.
"""

from __future__ import annotations

import pytest

from procarena.common import perf
from procarena.common.config import Config
from procarena.single import grading
from procarena.single.recipes import a1, b2

GOLD = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
        'BEGIN UPDATE "A" SET "x" = 1 WHERE "id" < para_id; END; $$;')


# --- A1 -------------------------------------------------------------------------------

class _Base:
    def __init__(self, prompt, sql=GOLD, dialect="postgres", calls=("CALL sp(1);",)):
        self.wellrounded_prompt = prompt
        self.modified_plsql = sql
        self.dialect = dialect
        self.calls = list(calls)


def test_a1_writes_its_prompt_with_a_model_like_everything_else():
    """The identity is gone: no SKIP_T3, no frame, so the pipeline runs T3."""
    assert not getattr(a1, "SKIP_T3", False)
    assert not hasattr(a1, "frame")


def test_a1_builds_no_material():
    built = a1.build(_Base("x"), None, Config(), _Journal())
    assert built.ok and built.materials == [] and built.hidden == {}
    assert a1.applicable(_Base("x", calls=()), Config()) == "no_grading_calls"


def test_a1_keeps_every_fact_because_nothing_carries_them_for_it():
    """The one contract that must not subtract: there is no attachment to subtract into."""
    keeps = a1.CONTRACT.keeps.lower()
    for required in ("threshold", "literal", "condition"):
        assert required in keeps, required
    assert "no attachment" in keeps or "nothing has been moved" in keeps
    assert "re-word, do not remove" in a1.CONTRACT.notes.lower()


def test_a1_still_drops_the_database_vocabulary():
    drops = a1.CONTRACT.drops.lower()
    assert "parameter name" in drops
    assert "table and column" in drops
    assert a1.CONTRACT.enforce_vocabulary


class _Journal:
    def event(self, *args, **kwargs):
        pass


# --- B2: the mechanical gates -------------------------------------------------------------

def test_b2_counts_numeric_range_loops_and_not_row_loops():
    assert b2.numeric_range_loops(
        "FOR i IN 1..200 LOOP PERFORM COUNT(*) FROM t; END LOOP;") == 1
    assert b2.numeric_range_loops("FOR i IN REVERSE 10..1 LOOP NULL; END LOOP;") == 1
    assert b2.numeric_range_loops(
        'FOR r IN SELECT * FROM "T" LOOP UPDATE "T" SET x = 1 WHERE id = r.id; END LOOP;') == 0
    assert b2.numeric_range_loops("-- FOR i IN 1..5 LOOP\nBEGIN NULL; END;") == 0


def test_b2_ladder_never_climbs_above_the_requested_top():
    assert b2.ladder(10000) == perf.LADDER
    assert b2.ladder(3000) == (2000, 1000, 500, 200, 100, 50)
    assert b2.ladder(50) == (50,)


def test_b2_refuses_a_read_only_gold():
    read_only = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
                 'DECLARE n integer; BEGIN SELECT count(*) INTO n FROM "A"; END; $$;')
    assert b2.applicable(_Base("x", sql=read_only), Config()) == "no_observable_writes"
    assert b2.applicable(_Base("x"), Config()) is None


# --- B2: the criterion ------------------------------------------------------------------

def _comparison(gold=1.0, baseline=2.0, candidate=1.0, *, work=(10, 30, 10),
                candidate_ok=True, same_state=True):
    roles = {}
    for name, seconds, scans in zip(("gold", "baseline", "candidate"),
                                    (gold, baseline, candidate), work):
        roles[name] = perf.Role(ok=True, seconds=seconds, samples=[seconds],
                                work={"scans": scans}, final_state="S")
    if not candidate_ok:
        roles["candidate"] = perf.Role(ok=False, error="boom")
    elif not same_state:
        roles["candidate"].final_state = "T"
    return perf.Comparison(roles=roles, scale_rows=1000, repeats=4, measure="scans")


def _record(criterion="time", min_speedup=1.1):
    return {"task_id": "t", "scenario": "b2", "gold_plsql": GOLD, "calls": ["CALL sp(1);"],
            "grading": {"submission": "procedure", "checks": ["ex", "performance"],
                        "performance": {"criterion": criterion, "min_speedup": min_speedup,
                                        "repeats": 4, "scale_rows": 1000,
                                        "baseline": "current_procedure.sql",
                                        "baseline_plsql": GOLD + " -- slow"}},
            "db_context": {"database": "d", "dialect": "postgres", "preamble": []},
            "single_turn": {"hidden": {}}}


def test_the_slow_version_fails_its_own_task(monkeypatch):
    """The property that makes B2 a task: handing the material back is not an answer."""
    monkeypatch.setattr(perf, "compare", lambda *a, **k: _comparison(candidate=2.0))
    passed, reason, metrics = grading.performance(_record(), GOLD)
    assert not passed and "not faster enough" in reason
    assert metrics["speedup_vs_baseline"] == 1.0


def test_a_faster_candidate_passes_and_its_numbers_are_reported(monkeypatch):
    monkeypatch.setattr(perf, "compare", lambda *a, **k: _comparison(candidate=1.2))
    passed, reason, metrics = grading.performance(_record(), GOLD)
    assert passed and reason == ""
    assert metrics["speedup_vs_baseline"] == pytest.approx(2.0 / 1.2, abs=1e-4)
    assert metrics["work_ratio_vs_baseline"] == 3.0
    assert metrics["ratio_vs_gold"] == pytest.approx(1.2, abs=1e-4)
    assert metrics["score_v1"] == pytest.approx(0.6 ** 1.2, abs=1e-4)
    assert metrics["same_state_as_gold"] is True


def test_a_candidate_that_does_something_else_at_scale_fails(monkeypatch):
    monkeypatch.setattr(perf, "compare",
                        lambda *a, **k: _comparison(candidate=0.5, same_state=False))
    passed, reason, _ = grading.performance(_record(), GOLD)
    assert not passed and "different state" in reason


def test_a_candidate_that_breaks_at_scale_fails(monkeypatch):
    monkeypatch.setattr(perf, "compare", lambda *a, **k: _comparison(candidate_ok=False))
    passed, reason, metrics = grading.performance(_record(), GOLD)
    assert not passed and "failed on scaled data" in reason
    assert metrics["score_v1"] == 0.0


def test_the_criterion_can_be_the_clock_the_counter_or_both(monkeypatch):
    # Faster by the clock, not by the counter.
    monkeypatch.setattr(perf, "compare",
                        lambda *a, **k: _comparison(candidate=1.0, work=(10, 30, 30)))
    assert grading.performance(_record("time"), GOLD)[0]
    assert not grading.performance(_record("work"), GOLD)[0]
    assert not grading.performance(_record("both"), GOLD)[0]
    # Faster by the counter, not by the clock.
    monkeypatch.setattr(perf, "compare",
                        lambda *a, **k: _comparison(candidate=2.0, work=(10, 30, 10)))
    assert not grading.performance(_record("time"), GOLD)[0]
    assert grading.performance(_record("work"), GOLD)[0]


def test_grade_runs_the_performance_check_only_after_ex_passes(monkeypatch):
    from procarena.common import ex

    monkeypatch.setattr(ex, "evaluate", lambda *a, **k: ex.Result(True))
    monkeypatch.setattr(perf, "compare", lambda *a, **k: _comparison(candidate=1.0))
    result = grading.grade(_record(), GOLD, {})
    assert result.correct and result.checks == {"submission": True, "ex": True,
                                                "performance": True}
    assert result.metrics["speedup_vs_baseline"] == 2.0

    monkeypatch.setattr(ex, "evaluate",
                        lambda *a, **k: ex.Result(False, 0, "state differs"))
    calls = []
    monkeypatch.setattr(perf, "compare", lambda *a, **k: calls.append(1))
    result = grading.grade(_record(), GOLD, {})
    assert not result.correct and "performance" not in result.checks and not calls


def test_a_task_without_a_baseline_cannot_be_graded_on_performance():
    record = _record()
    record["grading"]["performance"].pop("baseline_plsql")
    passed, reason, _ = grading.performance(record, GOLD)
    assert not passed and "no baseline" in reason


def test_the_score_formula_is_the_legacy_one():
    assert perf.score_v1(1.0, 1.0) == pytest.approx(0.6)
    assert perf.score_v1(0.5, 1.0) == pytest.approx(0.6 ** 0.5)
    assert perf.score_v1(1.0, 0.0) == 0.0


def test_b2_rejects_physical_row_addressing():
    assert b2.physical_addresses('UPDATE "T" SET x = 1 WHERE ctid = r.row_id;') == 1
    assert b2.physical_addresses("UPDATE t SET x = 1 WHERE ROWID = r.rid;") == 1
    assert b2.physical_addresses('UPDATE "T" SET x = 1 WHERE "id" = r."id";') == 0
    assert b2.physical_addresses("-- ctid\nSELECT 1;") == 0
