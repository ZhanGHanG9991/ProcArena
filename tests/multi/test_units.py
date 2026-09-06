"""Each profile's extractor, against the **real** artifacts on disk.

This is the guard implementation 1.1 asks for.  The premise that keeps the profiles small
is that we generated these surfaces ourselves, so extraction is recall rather than
parsing; the way that premise fails is silently, with an extractor returning zero units and
the record dropping at P0 for what looks like a size problem.  Reading the committed
corpora makes that failure loud and local instead.
"""

from __future__ import annotations

import pytest

from procarena.common.config import Config
from procarena.multi import pipeline, profiles, singleturn, units as U

# `st04` is a historical construction run: a small mixed-scenario corpus frozen at the
# layouts these extractors were first written against.  It is not shipped -- runs are
# not part of the repository -- so this file skips unless one is rebuilt under that
# name.  The same extractors are checked against the *delivered* corpus, on its own
# current layouts and with the design's own drop rates tolerated, in
# `test_units_filtered.py`, which is the guard that runs by default.
RUN = "st04"


def _all():
    try:
        return singleturn.load(RUN)
    except SystemExit:
        pytest.skip(f"{RUN} is not on disk; see test_units_filtered.py")


def _tasks(scenario):
    found = [task for task in _all() if task.scenario == scenario]
    if not found:
        pytest.skip(f"no {scenario} tasks in {RUN}")
    return found


def _extract(task):
    profile = profiles.profile(task.scenario, task.variant)
    loaded = pipeline.load_surfaces(task, profile)
    return profile, loaded, pipeline.extract_units(loaded, profile, task)


@pytest.mark.parametrize("scenario,surface,kind", [
    ("a1", "prompt", "requirement"),
    ("a2", "design_document.md", "rule"),
    ("a2", "design_document.md", "section"),
    ("a3", "prompt", "requirement"),
    ("a4", "slots.md", "slot"),
    ("a5", "prompt", "step"),
    ("b1", "change_request.md", "step"),
    ("b2", "current_procedure.sql", "region"),
    ("b3", "observed_behaviour.md", "fact"),
    ("b4", "prompt", "requirement"),
    ("c1", "constants.md", "constant"),
    ("c1", "prompt", "argmap"),
    ("c2", "source_oracle.sql", "region"),
])
def test_every_extractor_finds_units(scenario, surface, kind):
    for task in _tasks(scenario):
        _, _, units = _extract(task)
        found = U.of_kind(units.get(surface, []), kind)
        assert found, f"{task.task_id}: no {kind} units in {surface}"


def test_units_do_not_overlap_within_a_surface():
    """Overlapping units would let two operators produce overlapping edits, which have
    no well-defined inverse."""
    for task in _all():
        _, _, units = _extract(task)
        for name, group in units.items():
            by_kind = {}
            for unit in group:
                by_kind.setdefault(unit.kind, []).append(unit)
            for kind, same in by_kind.items():
                ordered = sorted(same, key=lambda unit: unit.span.start)
                for left, right in zip(ordered, ordered[1:]):
                    assert left.span.end <= right.span.start, \
                        f"{task.task_id} {name} {kind}: {left.id} overlaps {right.id}"


def test_unit_ids_are_unique_within_a_surface():
    for task in _all():
        _, _, units = _extract(task)
        for name, group in units.items():
            ids = [unit.id for unit in group]
            assert len(ids) == len(set(ids)), f"{task.task_id} {name}: duplicate unit ids"


def test_a2_rules_are_two_column_catalogue_rows():
    """`T1_A2` mandates the layout; this is what notices if that stops being true."""
    for task in _tasks("a2"):
        _, loaded, units = _extract(task)
        surface = loaded["design_document.md"]
        for unit in U.of_kind(units["design_document.md"], "rule"):
            body = unit.text(surface)
            assert body.startswith("| **") and body.count("|") >= 3, unit.id


def test_b1_tickets_open_with_a_summary_line():
    """`T1_B1_CHANGE` mandates it, and B1's contradiction site is placed against it."""
    for task in _tasks("b1"):
        assert task.materials["change_request.md"].startswith("Summary: "), task.task_id


def test_counts_resolve_to_the_designed_defaults():
    config = Config.from_env()
    for task in _all():
        profile, _, units = _extract(task)
        counts, breach = profile.counts.resolve(pipeline.all_units(units), config, task)
        assert not breach, f"{task.task_id}: {breach}"
        assert counts["contradiction"] in (0, 1), task.task_id
        assert sum(counts.values()) >= 2, f"{task.task_id}: {counts}"


def test_scenarios_that_take_no_jargon_say_so():
    """Design 6: B2, B3, C1 and C2 set x = 0, each for a stated reason.

    A3 was the fifth and is not any more.  Its x = 0 was a conclusion about *examples* --
    a coined name for one carries no load, because the delta underneath states everything
    the name could hide.  A3's surface is the prompt now (`profiles/a3.py`), and a coined
    term over a stated requirement is load-bearing there exactly as it is for A1.
    """
    config = Config.from_env()
    for task in _all():
        if task.scenario not in ("b2", "b3", "c1", "c2"):
            continue
        profile, _, units = _extract(task)
        counts, _ = profile.counts.resolve(pipeline.all_units(units), config, task)
        assert counts["jargon"] == 0, task.task_id


def test_the_override_table_has_exactly_three_entries():
    """Implementation 4.3 allowed four, B2's conversation made it five, and A3 losing its
    examples took two back off.

    A3's `mask` deleted whole `## Example k` sections and its `contradiction` doctored a
    starting-state excerpt against a retained example's before-value.  `recipes/a3.py`
    stopped generating examples, so both overrides addressed a surface that no longer
    exists and A3 now takes the shared operators over its prompt.  What is left is the
    three mechanical masks over *code*: B2 and C2 through one shared elision, and C1's
    field blanking.
    """
    total = {}
    for scenario in ("a1", "a2", "a3", "a4", "a5", "b1", "b2", "b3", "b4", "c1", "c2"):
        for name in profiles.profile(scenario).override:
            total[f"{scenario}.{name}"] = True
    assert sorted(total) == ["b2.mask", "c1.mask", "c2.mask"]


def test_b2_and_c2_share_one_elision():
    """One mechanical mask, parameterised by file, not two copies that drift."""
    from procarena.multi.profiles import b2, c2, elision

    assert b2.PROFILE.override["mask"].__qualname__ == c2.PROFILE.override["mask"].__qualname__
    assert b2.PROFILE.override["mask"] is not c2.PROFILE.override["mask"]
    assert elision.ELISION.startswith("--")


# --- C2's surface follows the source dialect, not the task's ---------------------

def test_c2_profile_names_the_source_dialects_material():
    """C2 migrates *from* the other dialect, so an Oracle task's material is the
    PostgreSQL one. A single hardcoded name is right for exactly one dialect, and the
    other one dropped every task as `internal_error: KeyError`."""
    from procarena.multi import profiles

    postgres = profiles.profile("c2", "", "postgres")
    oracle = profiles.profile("c2", "", "oracle")
    assert postgres.mask_surface == "source_oracle.sql"
    assert oracle.mask_surface == "source_postgres.sql"
    assert postgres.surfaces[0] == "source_oracle.sql"
    assert oracle.surfaces[0] == "source_postgres.sql"
    # Every surface-carrying field moves together, not just the one that is easy to spot.
    for built, expected in ((postgres, "source_oracle.sql"), (oracle, "source_postgres.sql")):
        assert built.contradiction_surface == expected


def test_profile_without_a_dialect_keeps_its_old_answer():
    """Callers that do not know the dialect still get a profile rather than an error."""
    from procarena.multi import profiles

    assert profiles.profile("c2").mask_surface == "source_oracle.sql"
    assert profiles.profile("a1").scenario == "a1"
