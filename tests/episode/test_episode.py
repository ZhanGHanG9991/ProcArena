"""The loop, the tools and the Selector, driven by a scripted solver."""

from __future__ import annotations

import json

import pytest

from procarena.common.journal import Journal
from procarena.episode import prompts, tools
from procarena.episode.runner import Episode, Settings
from procarena.episode.transcript import Transcript

from . import corpus
from .fake import FakeHarness, FakeSession, FakeSolver

# One run per sub-scenario; `corpus` resolves which from the task id.
RUN = "mtf-b1"


def _episode(tmp_path, script, task_id=corpus.B1, harness=None, **settings):
    task = corpus.load(task_id)
    return Episode(task, FakeSession(),
                   solver=FakeSolver(script), harness=harness or FakeHarness(),
                   journal=Journal(tmp_path / "trace.jsonl"),
                   transcript=Transcript(tmp_path / task_id),
                   settings=Settings(**settings)), task


def _a_table_of(task) -> str:
    """A table name this task's own schema actually declares.

    Naming one here would pin the test to whichever database the representative task
    happened to draw, and it does not draw the same one after a resample.
    """
    for line in task.db_context["schema_text"].splitlines():
        if line.startswith("table ") and " , columns" in line:
            return line[len("table "):].split(" , columns")[0].strip()
    raise AssertionError("no table in the task's schema_text")


def test_the_environment_tools_answer_from_the_record(tmp_path):
    task = corpus.load(corpus.B1)
    table = _a_table_of(task)
    episode, task = _episode(tmp_path, [
        ("get_schema", {}),
        ("describe_table", {"table": table}),
        ("sample_rows", {"table": table, "limit": 3}),
        ("submit", {"answer": task.gold_plsql}),
    ])
    record = episode.run()
    assert record["termination"] == "submit"
    steps = [json.loads(line) for line in
             (tmp_path / corpus.B1 / "transcript.jsonl").read_text().splitlines()]
    schema = next(item for item in steps if item["tool"] == "get_schema")
    assert schema["result"] == task.db_context["schema_text"]
    described = next(item for item in steps if item["tool"] == "describe_table")
    assert described["result"].startswith(f"table {table} ,")


def test_sample_rows_is_capped_at_the_configured_maximum(tmp_path):
    episode, _ = _episode(tmp_path, [("sample_rows", {"table": "x", "limit": 500})],
                          sample_rows_max=20, max_steps=1)
    episode.run()
    steps = [json.loads(line) for line in
             (tmp_path / corpus.B1 / "transcript.jsonl").read_text().splitlines()]
    assert len(steps[0]["result"].splitlines()) == 21   # header plus 20 rows


def test_submit_is_silent_about_a_malformed_submission(tmp_path):
    """Design 5.3. B3 submits a diff; nonsense is a failed submission, not a repair job."""
    episode, _ = _episode(tmp_path, [("submit", {"answer": "not a diff at all"})],
                          task_id=corpus.B3)
    record = episode.run()
    steps = [json.loads(line) for line in
             (tmp_path / corpus.B3 / "transcript.jsonl").read_text().splitlines()]
    assert steps[-1]["result"] == "received"
    assert record["submitted"] is True
    assert record["submission_malformed"] is True


def test_a_second_submission_is_refused(tmp_path):
    episode, task = _episode(tmp_path, [("submit", {"answer": "one"}),
                                        ("submit", {"answer": "two"})])
    episode.run()
    assert episode.submitted == "one"


def test_the_selector_always_offers_none_of_the_above_and_respects_the_cap(tmp_path):
    episode, _ = _episode(tmp_path, [
        ("ask_selector", {"question": "which?", "options": ["a", "b", "c", "d", "e", "f"]}),
    ], selector_options=4, max_steps=1)
    episode.run()
    steps = [json.loads(line) for line in
             (tmp_path / corpus.B1 / "transcript.jsonl").read_text().splitlines()]
    options = steps[0]["options"]
    assert options[0] == prompts.NONE_OF_THE_ABOVE
    assert len(options) == 4


def test_the_selector_reveals_the_entry_it_was_asked_about(tmp_path):
    task = corpus.load(corpus.B1)
    entry = next(item for item in task.oracle if item.op == "mask")
    episode, _ = _episode(tmp_path, [
        ("ask_selector", {"question": f"[[{entry.id}]] which?", "options": ["x", "y"]}),
    ], max_steps=1)
    record = episode.run()
    slot = next(item for item in record["recovery"] if item["id"] == entry.id)
    assert slot["revealed_at"] is not None
    assert slot["via"] == "ask_selector"


def test_option_one_refutes_rather_than_reveals(tmp_path):
    task = corpus.load(corpus.B1)
    entry = next(item for item in task.oracle if item.op == "mask")
    episode, _ = _episode(tmp_path, [
        ("ask_selector", {"question": f"[[{entry.id}]] which?", "options": ["x"]}),
    ], max_steps=1, harness=FakeHarness(selector_index=1))
    record = episode.run()
    slot = next(item for item in record["recovery"] if item["id"] == entry.id)
    assert slot["revealed_at"] is None
    assert slot["refuted"] == 1


def test_a_turn_with_no_tool_call_is_nudged_and_then_gives_up(tmp_path):
    episode, _ = _episode(tmp_path, [], max_steps=10)
    record = episode.run()
    assert record["termination"] == "no_tool_calls"
    assert record["steps"] == 3


def test_the_step_cap_warns_once_and_then_stops(tmp_path):
    episode, _ = _episode(tmp_path, [("get_schema", {})] * 20, max_steps=5)
    record = episode.run()
    assert record["termination"] == "max_steps"
    assert record["final_warning"] is True
    assert record["steps"] == 6          # the warning grants exactly one extra turn


def test_the_final_warning_lets_a_solver_submit(tmp_path):
    """The measured failure mode: a solver verifying forever with a working answer in
    hand.  The warning turn is submit-only, and a submission on it counts."""
    script = [("get_schema", {})] * 5 + [("submit", {"answer": "CREATE PROCEDURE ..."})]
    episode, _ = _episode(tmp_path, script, max_steps=5)
    record = episode.run()
    assert record["termination"] == "submit"
    assert record["final_warning"] is True
    assert record["submitted"] is True


def test_an_unknown_tool_is_an_error_the_solver_can_read(tmp_path):
    episode, _ = _episode(tmp_path, [("teleport", {})], max_steps=1)
    episode.run()
    steps = [json.loads(line) for line in
             (tmp_path / corpus.B1 / "transcript.jsonl").read_text().splitlines()]
    assert steps[0]["result"].startswith("error: no such tool")


@pytest.mark.parametrize("task_id", corpus.ids())
def test_every_task_plays_through_offline(tmp_path, task_id):
    """The whole corpus, end to end, with no API key and no database."""
    task = corpus.load(task_id)
    tags = " ".join(f"[[{entry.id}]]" for entry in task.oracle)
    script = [("get_schema", {}),
              ("ask_user", {"question": f"CONFLICT {tags} what do these mean?"}),
              ("compile_plsql", {"code": task.gold_plsql}),
              ("execute_scratch", {"sql": "SELECT 1"}),
              ("reset_scratch", {}),
              ("submit", {"answer": task.gold_plsql})]
    episode, _ = _episode(tmp_path, script, task_id=task_id)
    record = episode.run()
    assert record["termination"] == "submit"
    assert record["recovered"] == len(task.oracle), record["recovery"]
    assert record["oracle_size"] == len(task.oracle)
    assert record["questions"]["ask_user"] == 1


def _single(tmp_path, script, task_id=corpus.B1, **settings):
    task = corpus.load(task_id, stage="single")
    return Episode(task, FakeSession(),
                   solver=FakeSolver(script), harness=FakeHarness(),
                   journal=Journal(tmp_path / "trace.jsonl"),
                   transcript=Transcript(tmp_path / task_id),
                   settings=Settings(**settings)), task


def test_a_single_turn_task_plays_through_the_same_loop(tmp_path):
    """The pair is only comparable if one harness, one submission channel, one grader."""
    episode, task = _single(tmp_path, [("submit", {"answer": "x"})],
                            environment=False, ask_user=False, selector=False)
    record = episode.run()
    assert record["stage"] == "single"
    assert record["condition"] == "submit-only"
    assert record["termination"] == "submit"
    assert record["oracle_size"] == 0
    assert record["entries_per_question"] == 0.0


def test_submit_only_offers_exactly_one_tool(tmp_path):
    names = [item["function"]["name"]
             for item in tools.schemas(selector=True, sample_max=20, submission="x",
                                       environment=False)]
    assert names == ["submit"]


def test_the_comparable_condition_keeps_the_environment_and_drops_only_asking(tmp_path):
    names = [item["function"]["name"]
             for item in tools.schemas(selector=True, sample_max=20, submission="x",
                                       ask_user=False)]
    assert "ask_user" not in names and "ask_selector" not in names
    assert {"get_schema", "sample_rows", "compile_plsql", "execute_scratch",
            "reset_scratch", "submit"} <= set(names)


@pytest.mark.parametrize("environment,forbidden", [(False, "execute_scratch"),
                                                   (True, "ask_user")])
def test_the_prompt_never_describes_a_tool_the_solver_was_not_given(environment,
                                                                    forbidden):
    """A prompt that promises a missing tool is the cheapest way to make runs incomparable."""
    task = corpus.load(corpus.B1, stage="single")
    rendered = prompts.solver_prompt(task, "the procedure", max_steps=60,
                                     environment=environment, ask_user=False)
    assert forbidden not in rendered


def test_a_run_directory_is_claimed_by_one_process(tmp_path):
    """A second writer corrupts a run in a way its own verify cannot see."""
    from procarena.episode.pipeline import RunInProgress, _claim
    _claim(tmp_path, resume=False)
    with pytest.raises(RunInProgress):
        _claim(tmp_path, resume=False)


def test_a_finished_run_is_not_written_over_without_resume(tmp_path):
    from procarena.episode.pipeline import RunInProgress, _claim
    (tmp_path / "run.jsonl").write_text("{}\n")
    with pytest.raises(RunInProgress):
        _claim(tmp_path, resume=False)
    _claim(tmp_path, resume=True)         # --resume is the way to continue one


def test_an_episode_records_what_the_loc_channel_did(tmp_path):
    """End to end: a scripted ask, a routed answer, and the block in the record."""
    from procarena.multi.requirements import Requirement

    task = corpus.load(corpus.B1)
    task.requirements = [
        Requirement(id="N1", title="the ordering of the affected rows",
                    text="Work through the affected rows oldest first."),
        Requirement(id="N2", title="what happens when nothing matches",
                    text="When no row matches, finish quietly and change nothing."),
    ]
    episode = Episode(
        task, FakeSession(), solver=FakeSolver([
            ("ask_user", {"question": "{{((N1)) which order?}} {{<<refuse>> write it}}"}),
            ("submit", {"answer": task.gold_plsql}),
        ]),
        harness=FakeHarness(), journal=Journal(tmp_path / "trace.jsonl"),
        transcript=Transcript(tmp_path / "loc"),
        settings=Settings(fallback="loc"))
    record = episode.run()

    assert record["termination"] == "submit"
    assert record["condition"].endswith("+loc")
    assert record["simulator"]["fallback"] == "loc"
    assert record["loc"] == {"answers": 1, "refused": 1, "blocked": 0, "none": 0,
                             "items_used": ["N1"], "inventory_size": 2}
    steps = [json.loads(line) for line in
             (tmp_path / "loc" / "transcript.jsonl").read_text().splitlines()]
    asked = next(item for item in steps if item.get("tool") == "ask_user")
    assert asked["loc"]["items"] == ["N1"]
    assert task.gold_plsql.strip() not in asked["result"]


def test_a_run_without_inventories_refuses_the_loc_condition(monkeypatch):
    """Half a run with a fallback and half without is one number over two conditions."""
    from procarena.episode import pipeline as pipeline_module
    from procarena.episode.pipeline import NoInventory, check_inventories

    class Bare:
        requirements: list = []

    # Stubbed rather than pointed at a corpus: which runs happen to carry an inventory is
    # a property of the results directory, and a test that asserted one of them did not
    # would start failing the day somebody backfilled it.
    monkeypatch.setattr(pipeline_module.task_module, "load", lambda *a, **k: Bare())
    with pytest.raises(NoInventory) as error:
        check_inventories(RUN, ["one", "two"])
    assert "multi requirements" in str(error.value)


def test_a_run_with_inventories_passes_the_check(monkeypatch):
    from procarena.episode import pipeline as pipeline_module
    from procarena.episode.pipeline import check_inventories
    from procarena.multi.requirements import Requirement

    class Stocked:
        requirements = [Requirement(id="N1", title="t", text="x")]

    monkeypatch.setattr(pipeline_module.task_module, "load", lambda *a, **k: Stocked())
    check_inventories(RUN, ["one", "two"])
