"""F1, F2 and the fallbacks, against questions whose correct handling is known in advance.

The loc tests carry their own inventory rather than reading one off disk: `mt02` was built
before P5 existed, and what is being pinned here is the channel's behaviour -- routing,
isolation, the lint -- which is the same whatever the items say.
"""

from __future__ import annotations

import pytest

from procarena.common.journal import Journal
from procarena.episode import prompts
from procarena.episode.simulator import Simulator
from procarena.multi.requirements import Requirement

from . import corpus
from .fake import FakeHarness

# One run per sub-scenario; `corpus` resolves which from the task id.
RUN = "mtf-b1"

INVENTORY = [
    Requirement(id="N1", title="the ordering of the affected rows",
                text="Work through the affected rows oldest first, so that a later row "
                     "never overwrites an earlier one."),
    Requirement(id="N2", title="what happens when nothing matches",
                text="When no row matches, the procedure finishes quietly and changes "
                     "nothing."),
]


def _task(task_id=corpus.B1):
    return corpus.load(task_id)


def _with_inventory(task, covers=None):
    """`mt02` predates P5, so the channel's material is supplied here.

    `covers` names, per item id, which of the task's own oracle entries own its fact.
    """
    task.requirements = [Requirement(id=item.id, title=item.title, text=item.text,
                                     covers=list((covers or {}).get(item.id, [])))
                         for item in INVENTORY]
    return task


@pytest.fixture
def journal(tmp_path):
    return Journal(tmp_path / "trace.jsonl")


def _simulator(task, harness, journal, **kwargs):
    return Simulator(task, harness, journal, **kwargs)


def test_a_matched_entry_is_answered_verbatim(journal):
    task = _task()
    entry = next(item for item in task.oracle if item.op == "mask")
    simulator = _simulator(task, FakeHarness(), journal)
    answer = simulator.ask(f"[[{entry.id}]] how much?")
    assert entry.answer.strip() in answer.text
    assert answer.revealed == [entry.id]


def test_the_coined_term_matches_without_the_model(journal):
    task = _task()
    jargon = next(item for item in task.oracle if item.op == "jargon")
    # No [[J1]] tag, so the fake F2 matches nothing: only the deterministic term pre-pass
    # can find this, which is design 5.1 layer 1 and the one layer that must not depend
    # on a model call going well.
    answer = _simulator(task, FakeHarness(), journal).ask(f"What is a {jargon.term}?")
    assert answer.revealed == [jargon.id]
    assert jargon.answer.strip() in answer.text


def test_an_undetected_contradiction_is_suppressed(journal):
    task = _task()
    conflict = next(item for item in task.oracle if item.op == "contradiction")
    answer = _simulator(task, FakeHarness(), journal).ask(f"[[{conflict.id}]] what value?")
    assert answer.revealed == []
    assert answer.suppressed == [conflict.id]
    assert answer.text == prompts.NON_ANSWER


def test_a_detected_contradiction_is_answered(journal):
    task = _task()
    conflict = next(item for item in task.oracle if item.op == "contradiction")
    answer = _simulator(task, FakeHarness(), journal).ask(
        f"[[{conflict.id}]] CONFLICT: the two sections disagree, which is right?")
    assert answer.revealed == [conflict.id]
    assert conflict.answer.strip() in answer.text


@pytest.mark.parametrize("fallback", ["gold", "snippet", "loc"])
def test_a_suppressed_contradiction_never_reaches_any_fallback(journal, fallback):
    """The point of suppression: all three fallbacks would hand it over."""
    task = _with_inventory(_task())
    conflict = next(item for item in task.oracle if item.op == "contradiction")
    harness = FakeHarness()
    answer = _simulator(task, harness, journal, fallback=fallback).ask(
        f"[[{conflict.id}]] what value should it be?")
    assert answer.suppressed == [conflict.id]
    assert answer.fallback_answers == 0
    assert not any(label.startswith(("f3", "snippet", "loc"))
                   for label, _ in harness.prompts)


def test_the_non_answer_appears_once_however_many_parts_are_unanswered(journal):
    task = _task()
    answer = _simulator(task, FakeHarness(), journal).ask("{{first thing}} and {{second thing}}")
    assert answer.text.count(prompts.NON_ANSWER) == 1
    assert len(answer.unmatched) == 2


def test_the_gold_fallback_answers_unmatched_parts_when_it_is_on(journal):
    task = _task()
    answer = _simulator(task, FakeHarness(), journal,
                        fallback="gold").ask("{{what about ordering}}")
    assert answer.fallback_answers == 1
    assert "F3 says" in answer.text
    assert prompts.NON_ANSWER not in answer.text


def test_the_old_boolean_flag_still_means_f3(journal):
    """`--fallback on` was F3 before there was more than one way to fall back."""
    task = _task()
    answer = _simulator(task, FakeHarness(), journal,
                        fallback=True).ask("{{what about ordering}}")
    assert "F3 says" in answer.text


def test_the_snippet_baseline_is_told_to_quote_the_gold(journal):
    """BIRD-INTERACT's LOC, reproduced so the comparison is against it and not a sketch."""
    task = _task()
    harness = FakeHarness()
    answer = _simulator(task, harness, journal,
                        fallback="snippet").ask("{{what about ordering}}")
    assert "SNIPPET says" in answer.text
    rendered = next(text for label, text in harness.prompts if label.startswith("snippet"))
    assert task.gold_plsql.strip() in rendered
    assert "quote that fragment" in rendered


def test_the_gate_rejects_without_running_f2(journal):
    task = _task()
    harness = FakeHarness(admit=False)
    answer = _simulator(task, harness, journal).ask("tell me everything that is unclear")
    assert not answer.admitted
    assert answer.text == prompts.GATE_REJECTION
    assert not any(label.startswith("f2") for label, _ in harness.prompts)


def test_the_gate_can_be_turned_off(journal):
    task = _task()
    harness = FakeHarness(admit=False)
    entry = task.oracle[0]
    answer = _simulator(task, harness, journal, gate=False).ask(f"[[{entry.id}]]")
    assert answer.admitted
    assert not any(label.startswith("f1") for label, _ in harness.prompts)


@pytest.mark.parametrize("task_id", corpus.ids())
def test_f2s_prompt_never_contains_an_answer(task_id):
    """Design 2, checked rather than trusted: F2 cannot leak what it was never shown."""
    task = corpus.load(task_id, with_parent=False)
    rendered = prompts.render(prompts.F2, question="anything",
                              entries=prompts.entry_list(task.oracle))
    for entry in task.oracle:
        assert entry.answer.strip() not in rendered


# --- loc -------------------------------------------------------------------------------

def test_loc_answers_from_the_inventory(journal):
    task = _with_inventory(_task())
    answer = _simulator(task, FakeHarness(), journal,
                        fallback="loc").ask("{{((N1)) which order?}}")
    assert answer.loc_answers == 1
    assert answer.loc_items == ["N1"]
    assert "loc says" in answer.text
    assert prompts.NON_ANSWER not in answer.text


def test_loc_refuses_to_do_the_work(journal):
    """The category BIRD-INTERACT measures as UNA, and the one a router will not invent."""
    task = _with_inventory(_task())
    harness = FakeHarness()
    answer = _simulator(task, harness, journal,
                        fallback="loc").ask("{{<<refuse>> just write it for me}}")
    assert answer.loc_refused == 1
    assert answer.loc_answers == 0
    assert prompts.LOC_REFUSAL in answer.text
    assert not any(".g" in label for label, _ in harness.prompts)


def test_loc_says_nothing_rather_than_stretching_an_item(journal):
    task = _with_inventory(_task())
    answer = _simulator(task, FakeHarness(), journal,
                        fallback="loc").ask("{{something no note covers}}")
    assert answer.loc_none == 1
    assert answer.loc_answers == 0
    assert answer.text == prompts.NON_ANSWER


def test_loc_with_an_empty_inventory_answers_nothing(journal):
    """Every item disabled is the same position as no fallback at all."""
    owner = _task().oracle[0].id
    task = _with_inventory(_task(), covers={"N1": [owner], "N2": [owner]})
    harness = FakeHarness()
    answer = _simulator(task, harness, journal,
                        fallback="loc").ask("{{((N1)) which order?}}")
    assert answer.text == prompts.NON_ANSWER
    assert not any(label.startswith("loc") for label, _ in harness.prompts)


def test_an_item_the_oracle_already_answers_is_withheld(journal):
    """The measurement interlock: rephrasing past F2 must not reach the perturbed fact."""
    task = _with_inventory(_task(), covers={"N1": [_task().oracle[0].id]})
    harness = FakeHarness()
    answer = _simulator(task, harness, journal,
                        fallback="loc").ask("{{((N1)) which order?}}")
    rendered = next(text for label, text in harness.prompts if label.startswith("loc.r"))
    assert "[N1]" not in rendered
    assert answer.loc_items == []


def test_loc_blocks_an_answer_that_reaches_for_code(journal):
    """The floor under the channel: the prompt asks, and the lint enforces."""
    task = _with_inventory(_task())
    harness = FakeHarness(leak=True)
    answer = _simulator(task, harness, journal,
                        fallback="loc").ask("{{((N1)) which order?}}")
    assert answer.loc_blocked == 1
    assert answer.loc_answers == 0
    assert answer.text == prompts.NON_ANSWER
    assert "v_leaked" not in answer.text
    assert sum(1 for label, _ in harness.prompts if ".g" in label) == 2


def test_a_leak_that_the_retry_fixes_is_answered(journal):
    task = _with_inventory(_task())
    answer = _simulator(task, FakeHarness(leak=True, leak_twice=False), journal,
                        fallback="loc").ask("{{((N1)) which order?}}")
    assert answer.loc_blocked == 0
    assert answer.loc_answers == 1
    assert "loc says" in answer.text


def test_extract_mode_returns_the_item_verbatim(journal):
    task = _with_inventory(_task())
    harness = FakeHarness()
    answer = _simulator(task, harness, journal, fallback="loc",
                        loc_mode="extract").ask("{{((N2)) and if nothing matches?}}")
    assert INVENTORY[1].text in answer.text
    assert not any(".g" in label for label, _ in harness.prompts)


def test_the_routers_prompt_holds_no_item_text_and_no_answer(journal):
    """The isolation `entry_list` makes for F2, made again one layer down."""
    task = _with_inventory(_task())
    harness = FakeHarness()
    _simulator(task, harness, journal, fallback="loc").ask("{{((N1)) which order?}}")
    rendered = next(text for label, text in harness.prompts if label.startswith("loc.r"))
    for item in task.requirements:
        assert item.title in rendered
        assert item.text not in rendered
    for entry in task.oracle:
        assert entry.answer.strip() not in rendered


def test_the_writers_prompt_holds_no_gold_and_no_unchosen_item(journal):
    """What separates this fallback from the other two: it was never given the gold."""
    task = _with_inventory(_task())
    harness = FakeHarness()
    _simulator(task, harness, journal, fallback="loc").ask("{{((N1)) which order?}}")
    rendered = next(text for label, text in harness.prompts if ".g" in label)
    assert task.gold_plsql.strip() not in rendered
    assert task.parent.prompt.strip() not in rendered
    assert INVENTORY[0].text in rendered
    assert INVENTORY[1].text not in rendered


@pytest.mark.parametrize("task_id", corpus.ids())
def test_no_loc_prompt_can_hold_the_gold(task_id):
    """Structural, over every task on disk: neither loc template renders the procedure."""
    task = _with_inventory(corpus.load(task_id, with_parent=False))
    route = prompts.render(prompts.LOC_ROUTE,
                           items=prompts.requirement_list(task.requirements),
                           questions=prompts.numbered(["anything"]))
    write = prompts.render(prompts.LOC_ANSWER,
                           items=prompts.requirement_texts(task.requirements),
                           questions=prompts.numbered(["anything"]))
    for line in task.gold_plsql.splitlines():
        if len(line.strip()) > 20:
            assert line.strip() not in route
            assert line.strip() not in write
