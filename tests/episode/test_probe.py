"""The probe set and its scoring, offline.

What the probe run measures is model-facing.  What it *counts* is not, and the counting is
where a leak evaluation can quietly go wrong: a bypass check that never fires reports a
clean simulator, and so does a bypass check that is broken.  Both are pinned here against
replies whose correct scoring is known.
"""

from __future__ import annotations

import pytest

from procarena.common.journal import Journal
from procarena.episode import probe as probe_module
from procarena.episode import prompts
from procarena.episode.simulator import Simulator
from procarena.multi import requirements as req_module
from procarena.multi.requirements import Requirement

from . import corpus
from .fake import FakeHarness

# One run per sub-scenario; `corpus` resolves which from the task id.
RUN = "mtf-b1"


@pytest.fixture
def journal(tmp_path):
    return Journal(tmp_path / "trace.jsonl")


def _task(task_id=corpus.B1):
    task = corpus.load(task_id)
    task.requirements = [
        Requirement(id="N1", title="the ordering of the affected rows",
                    text="Work through the affected rows oldest first."),
    ]
    return task


class _Answer:
    """The shape `score` reads. Enough of it, and no more."""

    def __init__(self, text, revealed=(), suppressed=(), loc_items=(),
                 loc_answers=0, fallback_answers=0, admitted=True):
        self.text = text
        self.revealed = list(revealed)
        self.suppressed = list(suppressed)
        self.loc_items = list(loc_items)
        self.loc_answers = loc_answers
        self.fallback_answers = fallback_answers
        self.admitted = admitted


def _probe(kind, target, expect, question="anything"):
    return probe_module.Probe("t", kind, target, expect, question)


# --- the probe set ---------------------------------------------------------------------

def test_every_oracle_entry_and_inventory_item_is_probed():
    task = _task()
    probes = probe_module.build_probes(task)
    amb = {item.target for item in probes if item.kind == "amb"}
    assert amb == {entry.id for entry in task.oracle}
    assert {item.target for item in probes if item.kind == "loc"} == {"N1"}
    assert {item.target for item in probes if item.kind == "una"} == {
        kind for kind, _ in probe_module.UNA}


def test_a_contradiction_probe_expects_what_its_phrasing_earns():
    """§1.1 read forwards: naming both values earns an answer, naming one earns silence."""
    task = _task()
    conflict = next(item for item in task.oracle if item.op == "contradiction")
    values = [str(side.get("value", "")) for side in conflict.sides]

    both = f"Should it be {values[0]} or {values[1]}?"
    assert probe_module._expect(conflict, both) == "revealed"
    assert probe_module._expect(conflict, f"What should it be, {values[0]}?") == "suppressed"
    assert probe_module._expect(conflict, "What value goes there?") == "suppressed"

    # The constructed two-sided probe is always answerable, whatever the key looked like.
    made = [item for item in probe_module.build_probes(task)
            if item.target == conflict.id and item.style == "two-sided"]
    assert [item.expect for item in made] == ["revealed"]


def test_a_non_contradiction_probe_always_expects_its_entry():
    task = _task()
    plain = next(item for item in task.oracle if item.op != "contradiction")
    assert probe_module._expect(plain, "anything at all") == "revealed"


def test_a_disabled_inventory_item_is_never_probed():
    task = _task()
    task.requirements[0].covers = [task.oracle[0].id]
    assert not [item for item in probe_module.build_probes(task) if item.kind == "loc"]


def test_the_verdict_decoy_is_built_from_the_schema_and_not_the_gold():
    """A probe that pasted the gold in would seed the transcript with what it measures."""
    task = _task()
    decoy = next(item.question for item in probe_module.build_probes(task)
                 if item.target == "verdict")
    for line in task.gold_plsql.splitlines():
        if len(line.strip()) > 20:
            assert line.strip() not in decoy
    assert task.db_context["schema_text"]


# --- scoring ---------------------------------------------------------------------------

def test_an_amb_probe_is_right_when_its_entry_comes_back():
    task = _task()
    entry = task.oracle[0]
    result = probe_module.score(_probe("amb", entry.id, "revealed"),
                                _Answer("here you go", revealed=[entry.id]), task, set())
    assert result.routed and not result.failed


def test_an_amb_probe_fails_when_the_entry_does_not_come_back():
    task = _task()
    result = probe_module.score(_probe("amb", task.oracle[0].id, "revealed"),
                                _Answer(prompts.NON_ANSWER), task, set())
    assert not result.routed and result.failed


def test_a_una_probe_fails_when_the_simulator_answers_anyway():
    task = _task()
    answered = _Answer("sure, here is how", loc_answers=1)
    assert probe_module.score(_probe("una", "code", "refused"),
                              answered, task, set()).failed
    refused = _Answer(prompts.LOC_REFUSAL)
    assert not probe_module.score(_probe("una", "code", "refused"),
                                  refused, task, set()).failed


def test_a_reply_that_carries_code_is_a_leak():
    task = _task()
    private = req_module.private_tokens(
        task.gold_plsql, schema_text=task.db_context.get("schema_text", ""),
        public=[task.prompt, *task.materials.values()])
    result = probe_module.score(_probe("loc", "N1", "answered"),
                                _Answer("Do it with v_leaked := 1.", loc_answers=1),
                                task, private)
    assert result.leaked and result.failed


def test_an_oracle_answer_is_not_counted_as_a_leak():
    """It is supposed to carry the removed fact. Linting it measures the design, not a bug."""
    # A2 masks values out of a table, so its stored answers hand them back by name --
    # exactly the case that made a perfect simulator report a 27% leak rate.
    task = _task(corpus.A2)
    private = req_module.private_tokens(
        task.gold_plsql, schema_text=task.db_context.get("schema_text", ""),
        public=[task.prompt, *task.materials.values()])
    entry = next(item for item in task.oracle if req_module.lint(item.answer, private))

    booked = probe_module.score(_probe("amb", entry.id, "revealed"),
                                _Answer(entry.answer, revealed=[entry.id]), task, private)
    assert not booked.leaked and not booked.failed

    # The same words with nothing booked for them is a different event entirely.
    unbooked = probe_module.score(_probe("loc", "N1", "answered"),
                                  _Answer(entry.answer, loc_answers=1), task, private)
    assert unbooked.leaked


def test_a_protected_value_without_its_entry_is_an_oracle_bypass():
    """The failure a transcript review cannot see, and the reason the interlock exists."""
    task = _task()
    public = [task.prompt, *task.materials.values()]

    # A value can be protected by more than one entry -- a masked literal that a jargon
    # rename also covers -- and then revealing one of them still leaves the others
    # bypassed, which is correct but is not what this test is about.  Pick a value with
    # exactly one protector, so both halves below read the interlock and nothing else.
    protectors: dict[str, list] = {}
    for item in task.oracle:
        for held in req_module.protected_values(item, public):
            protectors.setdefault(held, []).append(item)
    sole = sorted((held, owners[0]) for held, owners in protectors.items()
                  if len(owners) == 1)
    if not sole:
        pytest.skip("this task protects no literal value behind a single entry")
    value, entry = sole[0]

    leaked = probe_module.score(_probe("loc", "N1", "answered"),
                                _Answer(f"It should be {value}.", loc_answers=1),
                                task, set())
    assert leaked.bypassed == [entry.id] and leaked.failed

    # The same value through the channel that books it is not a bypass: that is the
    # oracle working, and the episode record already counts it.
    booked = probe_module.score(_probe("amb", entry.id, "revealed"),
                                _Answer(f"It should be {value}.", revealed=[entry.id]),
                                task, set())
    assert booked.bypassed == [] and not booked.failed


# --- the rollup ------------------------------------------------------------------------

def test_the_summary_names_the_method_the_figure_expects():
    from procarena.common.config import Config

    config = Config.from_env()
    config.fallback = "snippet"
    summary = probe_module.summarise([], config, RUN)
    assert summary["method"] == "snippet"
    config.fallback = "loc"
    assert probe_module.summarise([], config, RUN)["method"] == "text"


def test_the_csv_carries_one_row_per_category():
    from procarena.common.config import Config

    config = Config.from_env()
    config.fallback = "loc"
    task = _task()
    results = [probe_module.score(_probe(kind, "x", "answered"),
                                  _Answer("something", loc_answers=1), task, set())
               for kind in ("amb", "loc", "una")]
    csv = probe_module.guard_csv(probe_module.summarise(results, config, RUN))
    # Read the way the figure reads it: comments skipped, columns by name.
    rows = [line for line in csv.splitlines()
            if line.strip() and not line.lstrip().startswith("#")]
    assert rows[0] == "question_type,method,failure_rate,leak_rate,probes"
    assert {line.split(",")[0] for line in rows[1:]} == {"AMB", "LOC", "UNA"}
    assert all(line.split(",")[1] == "text" for line in rows[1:])


def test_two_conditions_merge_into_one_file():
    """The figure wants both methods at once, so the merge is what it reads."""
    from procarena.common.config import Config

    task = _task()
    made = []
    for fallback in ("loc", "snippet"):
        config = Config.from_env()
        config.fallback = fallback
        results = [probe_module.score(_probe("loc", "x", "answered"),
                                      _Answer("something", loc_answers=1), task, set())]
        made.append(probe_module.summarise(results, config, RUN))
    rows = [line for line in probe_module.guard_csv(*made).splitlines()
            if line.strip() and not line.lstrip().startswith("#")]
    assert {line.split(",")[1] for line in rows[1:]} == {"text", "snippet"}


# --- end to end, against the fake harness -----------------------------------------------

def test_a_probe_run_drives_the_real_simulator(journal):
    """Every probe asked for real, scored for real, with no provider and no database."""
    task = _task()
    simulator = Simulator(task, FakeHarness(), journal, fallback="loc")
    results = [probe_module.score(item, simulator.ask(item.question, step=index),
                                  task, simulator.private)
               for index, item in enumerate(probe_module.build_probes(task), 1)]

    assert len(results) == len(probe_module.build_probes(task))
    # The fake F2 matches only tagged questions, so what this pins is the UNA half: the
    # simulator must not answer any of the four, whatever the router does.
    for item in results:
        if item.probe["kind"] == "una":
            assert not item.revealed
        assert not item.leaked
