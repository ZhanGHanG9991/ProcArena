"""Per-task token statistics: one bill per task, and nobody else's.

The failure this file exists for is not arithmetic, it is attribution.  A run shares one
`Client` and one run-level `Ledger` across every worker thread, so the obvious way to get
a per-task number -- read the ledger before and after -- measures the whole pool instead,
and does it *silently*: every total still adds up, every task just holds the wrong share
of it.  `test_two_episodes_running_at_once_do_not_share_a_bill` is the one that would
catch that, and it is the reason the accounting hangs off the per-task `Journal` rather
than off the client.
"""

from __future__ import annotations

import json
import threading
from concurrent.futures import ThreadPoolExecutor

from procarena.common.journal import Journal
from procarena.common.llm import ProviderError, Usage
from procarena.episode import report as report_module, tokens
from procarena.episode.runner import Episode, Settings
from procarena.episode.transcript import Transcript
from procarena.episode.verify import _token_problems

from . import corpus
from .fake import (HARNESS_IN, HARNESS_OUT, SOLVER_IN, SOLVER_OUT, FakeHarness,
                   FakeSession, FakeSolver)

# One run per sub-scenario; `corpus` resolves which from the task id.
RUN = "mtf-b1"
TASK = corpus.B1


def _episode(tmp_path, script, task_id=TASK, harness=None, solver=None, **settings):
    task = corpus.load(task_id)
    return Episode(task, FakeSession(),
                   solver=solver or FakeSolver(script), harness=harness or FakeHarness(),
                   journal=Journal(tmp_path / "trace" / f"{task_id}.jsonl"),
                   transcript=Transcript(tmp_path / task_id),
                   settings=Settings(**settings))


def _gold(task_id=TASK) -> str:
    return corpus.load(task_id).gold_plsql


def test_a_multi_turn_episode_sums_its_turns(tmp_path):
    """The stated contract: input and output are the sums over every turn."""
    episode = _episode(tmp_path, [
        ("get_schema", {}),
        ("describe_table", {"table": "Restaurant"}),
        ("submit", {"answer": _gold()}),
    ])
    record = episode.run()

    block = record["tokens"]
    assert block["turns"] == 3
    # The fake bills SOLVER_IN * turn, which is what a real transcript does: every turn
    # re-sends everything before it.
    assert block["input_tokens"] == SOLVER_IN * (1 + 2 + 3)
    assert block["output_tokens"] == SOLVER_OUT * 3
    # ...and the widest single context is the last turn, not the sum.
    assert block["max_input_tokens"] == SOLVER_IN * 3
    assert not _token_problems(record)


def test_a_single_turn_episode_is_one_turn_and_the_same_arithmetic(tmp_path):
    """`episode single` plays the same loop, so nothing special happens here on purpose."""
    episode = _episode(tmp_path, [("submit", {"answer": _gold()})],
                       environment=False, ask_user=False, selector=False)
    record = episode.run()
    assert record["tokens"]["turns"] == 1
    assert record["tokens"]["input_tokens"] == SOLVER_IN
    assert record["tokens"]["output_tokens"] == SOLVER_OUT


def test_the_harness_is_never_charged_to_the_solver(tmp_path):
    """Design 5: a solver that asks more questions must not look more expensive at the API."""
    episode = _episode(tmp_path, [
        ("ask_user", {"question": "what is the [[J1]] gate?"}),
        ("submit", {"answer": _gold()}),
    ])
    record = episode.run()
    block = record["tokens"]

    assert record["questions"]["ask_user"] == 1
    # F1 and F2 both ran, and neither is in the solver's number.
    assert block["harness"]["calls"] >= 2
    assert block["harness"]["input_tokens"] == HARNESS_IN * block["harness"]["calls"]
    assert block["input_tokens"] == SOLVER_IN * (1 + 2)
    assert block["total"]["input_tokens"] == (block["input_tokens"]
                                              + block["harness"]["input_tokens"])
    assert block["total"]["output_tokens"] == (SOLVER_OUT * 2
                                               + HARNESS_OUT * block["harness"]["calls"])
    assert not _token_problems(record)


def test_two_episodes_running_at_once_do_not_share_a_bill(tmp_path):
    """The one that catches a per-task number taken off a pool-wide ledger.

    Two episodes, different lengths, run concurrently the way `--workers` runs them.  If
    the accounting were hanging off the shared client, each record would hold some of the
    other's tokens and every total would still balance.
    """
    lengths = {"short": 1, "long": 4}
    # Forced to interleave: the short episode may not proceed past its first turn until
    # the long one has also taken a turn, so both are in flight at the same time and a
    # pool-wide ledger would have both tasks' tokens in it when either finishes.
    barrier = threading.Barrier(len(lengths), timeout=10)

    class Interleaved(FakeSolver):
        def converse(self, messages, tools, **kwargs):
            if self.turns == 0:
                barrier.wait()
            return super().converse(messages, tools, **kwargs)

    def play(name: str) -> dict:
        script = [("get_schema", {})] * (lengths[name] - 1)
        script.append(("submit", {"answer": _gold()}))
        return _episode(tmp_path / name, script,
                        solver=Interleaved(script)).run()

    with ThreadPoolExecutor(max_workers=2) as pool:
        results = dict(zip(lengths, pool.map(play, lengths)))

    for name, turns in lengths.items():
        block = results[name]["tokens"]
        assert block["turns"] == turns
        expected = SOLVER_IN * turns * (turns + 1) // 2
        assert block["input_tokens"] == expected, f"{name} holds another task's tokens"
        assert block["output_tokens"] == SOLVER_OUT * turns


def test_an_episode_that_dies_still_reports_what_it_burned(tmp_path):
    """A provider failure is the case where the bill is worst, so it is the worst one to
    report as zero.  The retries billed; the record says so."""

    class Failing:
        def converse(self, messages, tools, **kwargs):
            raise ProviderError("empty content", [
                Usage("fake-solver", "high", 900, 12000, 0.0, role="solver", wasted=True),
                Usage("fake-solver", "high", 900, 12000, 0.0, role="solver", wasted=True),
            ])

    record = _episode(tmp_path, [], solver=Failing()).run()
    block = record["tokens"]
    assert record["termination"] == "provider_error"
    assert block["output_tokens"] == 24000
    assert block["wasted"]["output_tokens"] == 24000
    assert block["wasted"]["calls"] == 2
    # No usable turn came back, so there is no turn to count -- two billed calls, zero
    # turns, and `steps` agrees.
    assert block["calls"] == 2 and block["turns"] == 0 and record["steps"] == 0
    assert not _token_problems(record)


def test_the_solver_turns_reach_the_trace(tmp_path):
    """Nothing recorded the solver's calls before this; the trace held only the harness."""
    episode = _episode(tmp_path, [("get_schema", {}),
                                  ("submit", {"answer": _gold()})])
    episode.run()
    events = [json.loads(line) for line
              in (tmp_path / "trace" / f"{TASK}.jsonl").read_text().splitlines()]
    solver = [item for item in events
              if item["kind"] == "model_call" and item["stage"] == "solver"]
    assert [item["label"] for item in solver] == ["solver.s1", "solver.s2"]
    assert solver[0]["input_tokens"] == SOLVER_IN


# --- the report -------------------------------------------------------------------------

def test_the_report_sums_per_task_records_and_keeps_each_one():
    records = [
        {"task_id": "b", "scenario": "b1", "dialect": "postgres", "steps": 4,
         "tokens": {"turns": 2, "input_tokens": 300, "output_tokens": 30,
                    "cached_input_tokens": 100, "cache_write_tokens": 0,
                    "uncached_input_tokens": 200, "max_input_tokens": 200,
                    "cost_usd": 0.02, "harness": {"cost_usd": 0.001}}},
        {"task_id": "a", "scenario": "a1", "dialect": "oracle", "steps": 2,
         "tokens": {"turns": 1, "input_tokens": 100, "output_tokens": 10,
                    "cached_input_tokens": 0, "cache_write_tokens": 0,
                    "uncached_input_tokens": 100, "max_input_tokens": 100,
                    "cost_usd": 0.01, "harness": {"cost_usd": 0.002}}},
    ]
    out = report_module.token_report(records)
    assert out["input_tokens"] == 400
    assert out["output_tokens"] == 40
    assert out["max_input_tokens"] == 200
    assert out["per_episode"]["input_tokens"] == 200
    assert [item["task_id"] for item in out["per_task"]] == ["a", "b"]
    assert out["per_task"][1]["input_tokens"] == 300


def test_a_run_from_before_token_statistics_reads_as_absent_not_free():
    assert report_module.token_report([{"task_id": "a"}, {"task_id": "b"}]) == {}

    mixed = report_module.token_report([
        {"task_id": "a"},
        {"task_id": "b", "tokens": {"turns": 1, "input_tokens": 10, "output_tokens": 1,
                                    "cost_usd": 0.5}},
    ])
    assert mixed["episodes"] == 1 and mixed["missing"] == 1
    # Averaged over what was measured, not over what was not.
    assert mixed["per_episode"]["input_tokens"] == 10

    table = report_module._summary_line("a1", "postgres", {
        "episodes": 2, "steps": 4, "questions": 0, "recovered": 0, "oracle": 0,
        "graded": 0, "ex_pass": 0, "spend": 0.0, "budgeted": 0, "exhausted": 0,
        "input_tokens": 0, "output_tokens": 0, "usd": 0.0, "measured": 0,
        **{op: 0 for op in report_module.OPS}})
    assert "| - | - | - |" in table


# --- the invariants verify checks --------------------------------------------------------

def test_verify_catches_a_cache_split_that_does_not_add_up():
    assert _token_problems({"tokens": {"input_tokens": 100, "cached_input_tokens": 90,
                                       "cache_write_tokens": 30,
                                       "uncached_input_tokens": 0}})
    assert _token_problems({"tokens": {"input_tokens": 100, "cached_input_tokens": 10,
                                       "cache_write_tokens": 0,
                                       "uncached_input_tokens": 50}})


def test_verify_catches_a_total_that_is_not_solver_plus_harness():
    problems = _token_problems({"tokens": {
        "input_tokens": 100, "cached_input_tokens": 0, "cache_write_tokens": 0,
        "uncached_input_tokens": 100,
        "harness": {"input_tokens": 10, "output_tokens": 1},
        "total": {"input_tokens": 100, "output_tokens": 1}}})
    assert any("total.input_tokens" in item for item in problems)


def test_verify_is_silent_about_a_record_that_predates_the_block():
    assert _token_problems({"task_id": "a", "steps": 9}) == []


# --- the block itself ---------------------------------------------------------------------

def test_the_block_of_a_task_that_spent_nothing_is_still_well_formed():
    from procarena.common.llm import Ledger
    block = tokens.block(Ledger())
    assert block["input_tokens"] == 0 and block["turns"] == 0
    assert block["total"]["cost_usd"] == 0.0
    assert "cached_calls" not in block
