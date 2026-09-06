from pathlib import Path

import pytest

from scripts.filter_singleturn import (Candidate, _format_ci, choose,
                                       choose_all_fail_longest,
                                       choose_b3_protocol_clean_fill, wilson)


def candidates(passed: int, failed: int, scenario: str = "b4") -> list[Candidate]:
    out = []
    for index in range(passed + failed):
        correct = index < passed
        out.append(Candidate(
            task_id=f"postgres_{scenario}_{index:03d}", scenario=scenario,
            correct=correct, reason="" if correct else "database state differs",
            grade={"correct": correct}, base_run="base", single_run="single",
            episode_run="episode", task_dir=Path("/tmp/task"),
            episode_task_dir=Path("/tmp/episode")))
    return out


@pytest.mark.parametrize(
    ("passed", "failed", "expected_passed"),
    [(165, 35, 85), (140, 60, 60), (100, 100, 36)],
)
def test_choose_minimises_ex_with_thirty_percent_floor(passed, failed, expected_passed):
    selected = choose(candidates(passed, failed))
    assert len(selected) == 120
    assert sum(item.correct for item in selected) == expected_passed


def test_choose_reduces_size_if_full_size_would_fall_below_floor():
    selected = choose(candidates(20, 180))
    assert len(selected) == 66
    assert sum(item.correct for item in selected) == 20
    assert sum(item.correct for item in selected) / len(selected) >= 0.30


def test_choose_is_deterministic_and_unique():
    pool = candidates(160, 40)
    first = choose(pool)
    second = choose(list(reversed(pool)))
    assert [item.task_id for item in first] == [item.task_id for item in second]
    assert len({item.task_id for item in first}) == 120


def test_choose_rejects_duplicate_ids():
    pool = candidates(1, 1)
    with pytest.raises(ValueError, match="unique"):
        choose(pool + [pool[0]])


def test_choose_all_failures_then_longest_correct():
    pool = candidates(5, 2)
    lengths = {"postgres_b4_000": 10, "postgres_b4_001": 50,
               "postgres_b4_002": 30, "postgres_b4_003": 20,
               "postgres_b4_004": 40}
    pool = [Candidate(**{**item.__dict__,
                         "gold_plsql_length": lengths.get(item.task_id, 0)})
            for item in pool]
    selected = choose_all_fail_longest(pool, size=5)
    assert {item.task_id for item in selected if not item.correct} == {
        "postgres_b4_005", "postgres_b4_006"}
    assert {item.task_id for item in selected if item.correct} == {
        "postgres_b4_001", "postgres_b4_002", "postgres_b4_004"}


def test_choose_all_failures_rejects_more_failures_than_target():
    with pytest.raises(ValueError, match="keep every failure"):
        choose_all_fail_longest(candidates(2, 5), size=4)


def test_b3_protocol_clean_fill_prefers_applicable_shape_over_invalid_json():
    pool = candidates(3, 3, scenario="b3")
    reasons = {
        "postgres_b3_003": "candidate did not create: syntax error",
        "postgres_b3_004": "submission rejected: edit 1: `old` does not match",
        "postgres_b3_005": "submission rejected: submission is not valid JSON: bad",
    }
    pool = [Candidate(**{**item.__dict__, "reason": reasons.get(item.task_id, "")})
            for item in pool]
    selected = choose_b3_protocol_clean_fill(pool, size=5)
    assert {item.task_id for item in selected} == {
        "postgres_b3_000", "postgres_b3_001", "postgres_b3_002",
        "postgres_b3_003", "postgres_b3_004"}


def test_wilson_contains_observed_fraction():
    low, high = wilson(65, 100)
    assert low < 0.65 < high


def test_format_ci_as_percentage_range():
    assert _format_ci({"wilson_95": [0.123456, 0.789012]}) == "12.3–78.9%"
