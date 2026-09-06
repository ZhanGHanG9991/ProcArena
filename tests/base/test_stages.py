"""The stage control flow, with the model and the database replaced by fakes.

What is under test here is the part of each stage that decides things: how many attempts
it makes, which gate verdict ends it, and which design-8 status it ends with.  Those
branches are otherwise only reachable by paying for a model call and waiting for it, so
they are the branches most likely to be wrong.
"""

from dataclasses import dataclass

import pytest

from procarena.common.config import Config
from procarena.common.corpus import Task
from procarena.common.db.base import CallOutcome, Trace
from procarena.common.journal import Journal
from procarena.common.llm import Reply, Usage
from procarena.base.stages import s1_enhance, s3_gate, s4_calls

GOLD = """CREATE OR REPLACE PROCEDURE sp(para_id integer)
LANGUAGE plpgsql AS $$
BEGIN
  UPDATE "T" SET "c" = 'x' WHERE "id" < para_id;
END; $$;"""

HARDER = GOLD.replace("BEGIN", "BEGIN\n  IF para_id > 0 THEN").replace(
    "END; $$;", "END IF;\nEND; $$;")
HARDER2 = HARDER.replace("IF para_id > 0 THEN", "IF para_id > 0 AND para_id < 99 THEN")


@pytest.fixture
def task():
    return Task(task_id="postgres_x_000", dialect="postgres", scenario="a2", index=0,
                source="test.json",
                record={"plsql": GOLD, "text": "do the thing", "database": "db",
                        "schema": {"schema_items": [], "foreign_keys": []},
                        "call": ["call sp(1);"]})


@pytest.fixture
def journal(tmp_path):
    return Journal(tmp_path / "t.jsonl")


@pytest.fixture
def config(tmp_path):
    settings = Config(api_key="test", run_dir=tmp_path / "run")
    return settings


class FakeClient:
    """Returns canned replies in order; records how many times it was called."""

    def __init__(self, replies):
        self.replies = list(replies)
        self.calls = []

    def complete(self, prompt, *, model=None, effort="high", label=""):
        self.calls.append((label, effort, prompt))
        text = self.replies.pop(0) if self.replies else "{}"
        return Reply(text, Usage(model or "m", effort, 1, 1, 0.0))


def _round(rule, sql):
    import json
    return json.dumps({"round": 1, "new_rule": rule, "modified_plsql": sql})


# --- S1 ------------------------------------------------------------------------------

def test_s1_accepts_two_composing_rounds(task, config, journal):
    client = FakeClient([_round("add a guard", HARDER), _round("tighten it", HARDER2)])
    result = s1_enhance.run(task, client, config, journal)
    assert result.ok and result.status == ""
    assert [r.round for r in result.rounds] == [1, 2]
    assert result.modified_plsql == HARDER2
    # Round 2 must have been shown round 1's output, not the original.
    assert HARDER in client.calls[1][2]


def test_s1_signature_drift_is_a_hard_failure_with_no_retry(task, config, journal):
    drifted = HARDER.replace("sp(para_id integer)", "sp(para_id bigint)")
    client = FakeClient([_round("rename", drifted), _round("ok now", HARDER)])
    result = s1_enhance.run(task, client, config, journal)
    assert result.status == "signature_drift"
    assert len(client.calls) == 1, "G0 must not be retried"


def test_s1_retries_a_complexity_failure_then_succeeds(task, config, journal):
    client = FakeClient([_round("cosmetic", GOLD), _round("real", HARDER),
                         _round("more", HARDER2)])
    result = s1_enhance.run(task, client, config, journal)
    assert result.ok
    assert result.rounds[0].attempts == 2
    assert "strictly more complex" in client.calls[1][2]


def test_s1_gives_up_after_max_round_attempts(task, config, journal):
    config.max_round_attempts = 3
    client = FakeClient([_round("cosmetic", GOLD)] * 4)
    result = s1_enhance.run(task, client, config, journal)
    assert result.status == "no_complexity_gain"
    assert len(client.calls) == 3


def test_s1_rejects_an_unparseable_reply_and_retries(task, config, journal):
    client = FakeClient(["not json at all", _round("real", HARDER),
                         _round("more", HARDER2)])
    result = s1_enhance.run(task, client, config, journal)
    assert result.ok and result.rounds[0].attempts == 2


# --- S3 ------------------------------------------------------------------------------

def _gate(task, config, journal, replies):
    client = FakeClient(replies)
    result = s3_gate.run(task, client, config, journal, wellrounded_prompt="P",
                         modified_plsql=HARDER, rules=["r"])
    return result, client


def test_s3_passes_on_a_lossless_screen(task, config, journal):
    result, client = _gate(task, config, journal, ["lossless"])
    assert result.ok and result.screens == ["lossless"]
    assert len(client.calls) == 1, "a lossless screen must not adjudicate"


def test_s3_pass_one_is_biased_and_pass_two_is_not(task, config, journal):
    replies = ["lossy", '{"genuine": true, "missing": "the threshold"}',
               '{"wellrounded_prompt": "P2"}', "lossless"]
    result, client = _gate(task, config, journal, replies)
    assert result.ok and result.regenerations == 1 and result.prompt == "P2"
    first_screen, second_screen = client.calls[0][2], client.calls[3][2]
    assert "answer `lossy`" in first_screen
    assert "answer `lossy`" not in second_screen


def test_s3_treats_a_non_genuine_verdict_as_a_false_positive(task, config, journal):
    result, client = _gate(task, config, journal,
                           ["lossy", '{"genuine": false, "missing": ""}'])
    assert result.ok and result.regenerations == 0
    assert len(client.calls) == 2, "a false positive must not regenerate"


def test_s3_drops_on_a_second_genuine_verdict(task, config, journal):
    replies = ["lossy", '{"genuine": true, "missing": "a"}',
               '{"wellrounded_prompt": "P2"}',
               "lossy", '{"genuine": true, "missing": "b"}']
    result, _ = _gate(task, config, journal, replies)
    assert not result.ok and result.status == "wellrounded_lossy"
    assert result.detail == "b"


def test_s3_downgrades_a_genuine_verdict_with_nothing_concrete(task, config, journal):
    # "genuine" with no missing text cannot drive a regeneration, so it is not genuine.
    result, client = _gate(task, config, journal,
                           ["lossy", '{"genuine": true, "missing": ""}'])
    assert result.ok and result.regenerations == 0


# --- S4 ------------------------------------------------------------------------------

@dataclass
class FakeBackend:
    """Executes calls whose text encodes their outcome: `ok<n>` -> state n, `bad` -> error."""

    create_error: str | None = None

    def trace(self, database, preamble, procedure, calls, *, statement_timeout_ms=0):
        result = Trace(create_error=self.create_error, initial_state="s0")
        if self.create_error:
            return result
        previous = "s0"
        for index, call in enumerate(calls):
            if call.startswith("bad"):
                result.outcomes.append(
                    CallOutcome(index, call, False, "boom", previous, False))
                continue
            state = call.split()[0]
            result.outcomes.append(
                CallOutcome(index, call, True, "", state, state != previous))
            previous = state
    
        return result


def _with_backend(monkeypatch, fake):
    monkeypatch.setattr(s4_calls, "backend", lambda dialect: fake)


def test_s4_accepts_a_clean_suite(task, config, journal, monkeypatch):
    _with_backend(monkeypatch, FakeBackend())
    import json
    client = FakeClient([json.dumps({"calls": ["s1 a", "s2 b", "s3 c", "s4 d"]})])
    result = s4_calls.run(task, client, config, journal, modified_plsql=HARDER)
    assert result.ok and len(result.calls) == 4 and result.distinct_states == 4
    assert result.effort == config.s4_effort, "the first attempt must stay cheap"


def test_s4_rejects_duplicate_states_and_failures_then_escalates(task, config, journal,
                                                                 monkeypatch):
    _with_backend(monkeypatch, FakeBackend())
    import json
    client = FakeClient([
        # s1 -> new; s2 -> new; s2 again -> no visible effect; s1 again -> a state
        # the suite already visited; bad -> does not execute.  2 kept.
        json.dumps({"calls": ["s1 a", "s2 b", "s2 c", "s1 d", "bad e"]}),
        json.dumps({"calls": ["s3 f", "s4 g"]}),                 # 2 more -> 4
    ])
    result = s4_calls.run(task, client, config, journal, modified_plsql=HARDER)
    assert result.ok and len(result.calls) == 4
    assert result.attempts == 2
    assert result.effort == config.s4_escalated_effort, "a retry must escalate"
    assert client.calls[1][1] == "high"
    feedback = client.calls[1][2]
    assert "failed to execute" in feedback
    assert "already produced" in feedback
    assert "left the database state unchanged" in feedback
    assert "s1 a" in feedback and "s2 b" in feedback, "accepted calls must be shown"


def test_s4_drops_when_it_cannot_reach_min_calls(task, config, journal, monkeypatch):
    _with_backend(monkeypatch, FakeBackend())
    import json
    client = FakeClient([json.dumps({"calls": ["s1 a", "bad b"]})] * 3)
    result = s4_calls.run(task, client, config, journal, modified_plsql=HARDER)
    assert not result.ok and result.status == "call_suite_insufficient"
    assert result.attempts == config.max_call_attempts


def test_s4_stops_paying_the_model_when_the_gold_does_not_create(task, config, journal,
                                                                 monkeypatch):
    _with_backend(monkeypatch, FakeBackend(create_error="syntax error at or near ..."))
    import json
    client = FakeClient([json.dumps({"calls": ["s1 a"]})] * 3)
    result = s4_calls.run(task, client, config, journal, modified_plsql=HARDER)
    assert not result.ok and result.status == "call_suite_insufficient"
    assert "did not create" in result.detail
    assert len(client.calls) == 1, "no call can fix a gold that will not compile"


def test_s4_replays_until_the_kept_suite_is_self_consistent(task, config, journal,
                                                            monkeypatch):
    """A call kept next to a rejected predecessor must be re-judged without it.

    `dup` reaches a fresh state only from the position it occupied in the first replay.
    Once the calls in front of it are rejected it shifts forward, collapses back onto the
    initial state, and has to be rejected too. A single replay would have shipped it.
    """

    class Chained(FakeBackend):
        def trace(self, database, preamble, procedure, calls, *, statement_timeout_ms=0):
            result = Trace(initial_state="s0")
            previous = "s0"
            for index, call in enumerate(calls):
                if call.startswith("bad"):
                    result.outcomes.append(
                        CallOutcome(index, call, False, "boom", previous, False))
                    continue
                if call.startswith("dup"):
                    state = "s2" if index == 3 else "s0"
                else:
                    state = call.split()[0]
                result.outcomes.append(
                    CallOutcome(index, call, True, "", state, state != previous))
                previous = state
            return result

    _with_backend(monkeypatch, Chained())
    import json
    client = FakeClient([json.dumps({"calls": ["bad z", "s1 a", "s1 b", "dup c"]})] * 3)
    result = s4_calls.run(task, client, config, journal, modified_plsql=HARDER)
    # s1 a survives; s1 b duplicates it; dup c only looked new behind s1 b.
    assert result.calls == ["s1 a"]
    assert not result.ok and result.status == "call_suite_insufficient"


def test_s1_execution_check_is_off_unless_asked_for(task, config, journal, monkeypatch):
    called = []
    monkeypatch.setattr(s1_enhance, "_execution_failure",
                        lambda *a, **k: called.append(1) or "boom")
    client = FakeClient([_round("a", HARDER), _round("b", HARDER2)])
    assert s1_enhance.run(task, client, config, journal).ok
    assert not called, "--verify-gold is off by default"


def test_s1_retries_a_gold_that_does_not_run_when_verify_gold_is_on(task, config,
                                                                    journal, monkeypatch):
    config.verify_gold = True
    failures = ['column "country_id" does not exist', "", ""]
    monkeypatch.setattr(s1_enhance, "_execution_failure",
                        lambda *a, **k: failures.pop(0))
    client = FakeClient([_round("a", HARDER), _round("a again", HARDER),
                         _round("b", HARDER2)])
    result = s1_enhance.run(task, client, config, journal)
    assert result.ok and result.rounds[0].attempts == 2
    assert "does not run" in client.calls[1][2]
    assert "country_id" in client.calls[1][2], "the database's own error is the feedback"
