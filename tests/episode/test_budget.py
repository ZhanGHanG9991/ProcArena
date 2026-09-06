"""The action budget: the ledger, the warning path, and off-mode byte-compatibility."""

from __future__ import annotations

import json

import pytest

from procarena.common.journal import Journal
from procarena.episode import prompts
from procarena.episode.budget import Budget, DEFAULT_COSTS, parse_costs
from procarena.episode.runner import Episode, Settings, _condition
from procarena.episode.transcript import Transcript

from . import corpus
from .fake import FakeHarness, FakeSession, FakeSolver

# One run per sub-scenario; `corpus` resolves which from the task id.
RUN = "mtf-b1"
TASK = corpus.B1


def _episode(tmp_path, script, task_id=TASK, harness=None, **settings):
    task = corpus.load(task_id)
    return Episode(task, FakeSession(),
                   solver=FakeSolver(script), harness=harness or FakeHarness(),
                   journal=Journal(tmp_path / "trace.jsonl"),
                   transcript=Transcript(tmp_path / task_id),
                   settings=Settings(**settings)), task


# --- the ledger -------------------------------------------------------------------------

def test_spend_is_the_hand_sum_and_submit_is_free(tmp_path):
    episode, task = _episode(tmp_path, [
        ("get_schema", {}),                                  # 1.0
        ("describe_table", {"table": "Restaurant"}),         # 0.5
        ("sample_rows", {"table": "Restaurant", "limit": 2}),  # 0.5
        ("execute_scratch", {"sql": "SELECT 1"}),            # 1.0
        ("reset_scratch", {}),                               # 0.5
        ("submit", {"answer": "x"}),                         # 0
    ], budget=True)
    record = episode.run()
    budget = record["budget"]
    assert budget["spent"] == pytest.approx(3.5)
    assert budget["by_tool"] == {"get_schema": 1.0, "describe_table": 0.5,
                                 "sample_rows": 0.5, "execute_scratch": 1.0,
                                 "reset_scratch": 0.5, "submit": 0.0}
    assert budget["exhausted"] is False
    assert record["termination"] == "submit"
    assert sum(budget["by_tool"].values()) == pytest.approx(budget["spent"])


def test_failed_calls_are_charged_and_itemized(tmp_path):
    episode, _ = _episode(tmp_path, [
        ("describe_table", {"table": "no_such_table"}),      # ToolError, still 0.5
        ("submit", {"answer": "x"}),
    ], budget=True)
    record = episode.run()
    assert record["budget"]["spent"] == pytest.approx(0.5)
    assert record["budget"]["wasted"]["tool_error"] == pytest.approx(0.5)


def test_gated_asks_are_charged_and_itemized(tmp_path):
    episode, _ = _episode(tmp_path, [
        ("ask_user", {"question": "tell me everything"}),
        ("submit", {"answer": "x"}),
    ], harness=FakeHarness(admit=False), budget=True)
    record = episode.run()
    assert record["budget"]["spent"] == pytest.approx(2.0)
    assert record["budget"]["wasted"]["gated"] == pytest.approx(2.0)
    assert record["questions"]["gated"] == 1


def test_the_limit_resolves_against_the_oracle(tmp_path):
    episode, task = _episode(tmp_path, [("submit", {"answer": "x"})], budget=True)
    assert episode.budget.limit == 14 + 2 * len(task.oracle) + 6


# --- exhaustion -------------------------------------------------------------------------

def test_exhaustion_warns_then_accepts_a_submission(tmp_path):
    episode, _ = _episode(tmp_path, [
        ("get_schema", {}),                    # 1.0 >= limit -> warned next turn
        ("submit", {"answer": "x"}),           # on the warned, submit-only turn
    ], budget=True, budget_limit=1.0)
    record = episode.run()
    assert record["termination"] == "submit"
    assert record["budget"]["exhausted"] is True
    assert record["final_warning"] is True
    steps = [json.loads(line) for line in
             (tmp_path / TASK / "transcript.jsonl").read_text().splitlines()]
    warned = [item for item in steps if item.get("actor") == "harness"]
    assert warned and "budget exhausted" in warned[0]["result"]


def test_exhaustion_without_a_submission_terminates_on_budget(tmp_path):
    episode, _ = _episode(tmp_path, [
        ("get_schema", {}),
        ("get_schema", {}),                    # the warned turn wastes itself
    ], budget=True, budget_limit=1.0)
    record = episode.run()
    assert record["termination"] == "budget"
    assert record["submitted"] is False


def test_a_multi_call_turn_overdrafts_visibly(tmp_path):
    episode, _ = _episode(tmp_path, [
        [("get_schema", {}), ("execute_scratch", {"sql": "SELECT 1"}),
         ("execute_scratch", {"sql": "SELECT 2"})],          # 3.0 against a limit of 1.5
        ("submit", {"answer": "x"}),
    ], budget=True, budget_limit=1.5)
    record = episode.run()
    assert record["budget"]["spent"] == pytest.approx(3.0)   # all three ran and charged
    assert record["budget"]["spent"] > record["budget"]["limit"]
    assert record["termination"] == "submit"                 # warned turn still submits


def test_max_steps_still_guards_and_keeps_its_name(tmp_path):
    episode, _ = _episode(tmp_path, [
        ("reset_scratch", {}), ("reset_scratch", {}), ("reset_scratch", {}),
    ], budget=True, budget_limit=50.0, max_steps=2)
    record = episode.run()
    assert record["termination"] == "max_steps"


# --- awareness --------------------------------------------------------------------------

def test_the_solver_is_told_prices_and_running_spend(tmp_path):
    episode, task = _episode(tmp_path, [
        ("get_schema", {}),
        ("submit", {"answer": "x"}),
    ], budget=True)
    episode.run()
    text = prompts.solver_prompt(
        task, "the procedure", max_steps=60, budget=episode.budget,
        offered=["get_schema", "ask_user", "submit"])
    assert "action budget" in text and "ask_user 2" in text and "get_schema 1" in text
    assert "submit" not in text.split("Costs per call:")[1].split(".")[0]


def test_tool_results_carry_the_running_spend_trailer(tmp_path):
    episode, _ = _episode(tmp_path, [
        ("get_schema", {}),
        ("submit", {"answer": "x"}),
    ], budget=True)
    episode.run()
    # the message list the solver saw is gone with the run; assert via transcript spend
    steps = [json.loads(line) for line in
             (tmp_path / TASK / "transcript.jsonl").read_text().splitlines()]
    schema_step = next(item for item in steps if item.get("tool") == "get_schema")
    assert schema_step["spent"] == pytest.approx(1.0)


# --- off-mode byte compatibility --------------------------------------------------------

def test_budget_off_is_byte_identical(tmp_path):
    episode, task = _episode(tmp_path, [("submit", {"answer": "x"})])
    record = episode.run()
    assert "budget" not in record
    text = prompts.solver_prompt(task, "the procedure", max_steps=60)
    assert text.rstrip().endswith(
        "You have a budget of 60 steps; every reply and every tool call spends one. "
        "When it runs out you get one final turn on which only `submit` works, and a "
        "task that ends without a submission scores nothing -- so keep enough budget "
        "to finish, and prefer submitting a good answer over verifying a perfect one.")
    assert "action budget" not in text


# --- plumbing ---------------------------------------------------------------------------

def test_parse_costs_overrides_and_refuses_unknown_names():
    costs = parse_costs("ask_user=3,sample_rows=1")
    assert costs["ask_user"] == 3.0 and costs["sample_rows"] == 1.0
    assert costs["get_schema"] == DEFAULT_COSTS["get_schema"]
    with pytest.raises(SystemExit):
        parse_costs("no_such_tool=1")
    with pytest.raises(SystemExit):
        parse_costs("ask_user=lots")


def test_limit_override_and_rounding():
    fixed = Budget.resolve(oracle_size=5, base=14, per_entry=2, patience=6,
                           limit_override=24.0)
    assert fixed.limit == 24.0 and fixed.policy() == "B24"
    rounded = Budget.resolve(oracle_size=4, base=14, per_entry=2, patience=6,
                             rounding=5)
    assert rounded.limit == 30.0                     # 28 rounded up to 30
    formula = Budget.resolve(oracle_size=4, base=14, per_entry=2, patience=6)
    assert formula.policy() == "B14+2L+6"


def test_the_condition_string_names_the_policy():
    on = Settings(budget=True)
    assert _condition(on) == "tools+ask@B14+2L+6"
    pinned = Settings(budget=True, budget_limit=24.0)
    assert _condition(pinned) == "tools+ask@B24"
    off = Settings()
    assert _condition(off) == "tools+ask"
