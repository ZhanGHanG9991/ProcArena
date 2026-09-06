"""Oracle validation, the `required` rule, and the tier transform.

The oracle is what this stage exists to produce, so the rules of design 5 are enforced at
construction rather than checked in a report.  The last test here is the one that matters
most: `single_turn.hidden` is the answer key to the *code*, and a simulator that reads it
hands the solver the gold.
"""

from __future__ import annotations

import pytest

from procarena.multi.oracle import Entry, InvalidEntry, from_record, number, validate_all


def _jargon(**kw):
    base = dict(id="J1", op="jargon", key="what is a visit-sweep gate?",
                answer="It is the condition Rating > 200.", term="visit-sweep gate",
                aliases=["visit-sweep gate"], restores={"text": "Rating > 200"})
    return Entry(**{**base, **kw})


def _contradiction(**kw):
    base = dict(id="C1", op="contradiction", key="which rating threshold is right?",
                answer="Section 2 is right: the threshold is 200.",
                restores={"text": ""},
                sides=[{"where": "doc: section 2", "text": "above 200", "value": "200"},
                       {"where": "doc: summary", "text": "above 150", "value": "150"}],
                truthful_side="doc: section 2")
    return Entry(**{**base, **kw})


def test_a_valid_jargon_entry_passes():
    _jargon().validate()


def test_a_jargon_entry_must_carry_its_term_as_an_alias():
    with pytest.raises(InvalidEntry):
        _jargon(aliases=["something else"]).validate()


def test_an_entry_that_is_not_load_bearing_is_refused():
    with pytest.raises(InvalidEntry):
        _jargon(required=False).validate()


def test_an_entry_with_no_restores_cannot_be_reverted():
    with pytest.raises(InvalidEntry):
        Entry(id="M1", op="mask", key="how much?", answer="By 15.").validate()


def test_a_contradiction_needs_two_sides_and_a_verdict():
    _contradiction().validate()
    with pytest.raises(InvalidEntry):
        _contradiction(sides=[{"where": "doc", "text": "x", "value": "1"}]).validate()
    with pytest.raises(InvalidEntry):
        _contradiction(truthful_side="doc: nowhere").validate()


def test_numbering_is_per_operator_and_stable():
    entries = number([_jargon(id=""), _jargon(id="", term="r-tier gate",
                                              aliases=["r-tier gate"]),
                      _contradiction(id="")])
    assert [entry.id for entry in entries] == ["J1", "J2", "C1"]


def test_a_record_round_trips():
    entry = _contradiction()
    assert from_record(entry.as_record()).as_record() == entry.as_record()


def test_more_retractions_than_declared_claims_is_refused():
    entry = Entry(id="M1", op="mask", key="what value?", answer="15.",
                  restores={"text": "by 15"}, retracted_claim="every slot is defined")
    validate_all([entry], claims_declared=1)
    with pytest.raises(InvalidEntry):
        validate_all([entry], claims_declared=0)


def test_the_emitted_record_never_carries_the_single_turn_answer_key():
    """Design 8: `hidden` stays with the single-turn parent, which the record points at."""
    from procarena.common.config import Config
    from procarena.multi import pipeline, profiles, singleturn

    tasks = [task for task in singleturn.load("filtered-b1") if task.hidden]
    if not tasks:
        pytest.skip("no single-turn tasks with a hidden block on disk")
    config = Config.from_env()
    for task in tasks:
        profile = profiles.profile(task.scenario, task.variant)
        loaded = pipeline.load_surfaces(task, profile)
        record = pipeline.emit(task, profile, loaded,
                               {"prompt": task.prompt, **task.materials}, [],
                               {"jargon": 0, "mask": 0, "contradiction": 0}, config, [])
        blob = repr(record)
        for key in task.hidden:
            assert f"'{key}'" not in blob, f"{task.task_id}: `hidden.{key}` was emitted"
        assert "hidden" not in record.get("multi_turn", {})
