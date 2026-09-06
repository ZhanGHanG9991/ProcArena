"""The whole pipeline, offline, over every single-turn task on disk.

The model-facing half is measured on a smoke run; what is pinned here is everything
around it, against a scripted stand-in (`tests/multi/fake.py`) that answers each operator
with the smallest reply satisfying its postconditions.  That is enough to exercise the
real prompts, the real parsing, span location, the fence, claim retraction, layered
reversion, the emitted record and the tier transform -- for all nine sub-scenarios, in a
fifth of a second, with no provider and no database.
"""

from __future__ import annotations

import json

import pytest

from procarena.common.config import Config
from procarena.common.journal import Journal
from procarena.common.runner import Outcome
from procarena.multi import pipeline, singleturn, tier
from procarena.multi.oracle import from_record, validate_all
from tests.multi.fake import FakeClient

RUN = "filtered-b1"


def _built(tmp_path):
    config = Config.from_env()
    config.material_retries = 1
    out = []
    for task in singleturn.load(RUN):
        outcome = pipeline.build(task, FakeClient(config), config,
                                 Journal(tmp_path / f"{task.task_id}.jsonl"))
        out.append((task, outcome))
    return config, out


@pytest.fixture(scope="module")
def built(tmp_path_factory):
    return _built(tmp_path_factory.mktemp("multi"))


def test_every_task_builds(built):
    _, results = built
    failed = [(task.task_id, outcome.status, outcome.detail)
              for task, outcome in results if not outcome.ok]
    assert not failed, failed


def test_every_task_has_a_non_trivial_oracle(built):
    _, results = built
    for task, outcome in results:
        entries = outcome.record["oracle"]
        assert len(entries) >= 2, f"{task.task_id}: {len(entries)} entries"
        validate_all([from_record(entry) for entry in entries],
                     claims_declared=len(entries))


def test_the_counts_match_what_was_applied(built):
    """A record that claims x = 3 and carries one jargon entry is a silent reduction."""
    _, results = built
    for task, outcome in results:
        block = outcome.record["multi_turn"]
        for op in ("jargon", "mask", "contradiction"):
            assert block["applied"][op] <= block["counts"][op], task.task_id
        assert block["applied"]["contradiction"] in (0, 1), task.task_id


def test_the_frozen_artifacts_are_byte_identical(built):
    _, results = built
    for task, outcome in results:
        texts = outcome.record["_material_texts"]
        from procarena.multi import profiles
        profile = profiles.profile(task.scenario, task.variant)
        for name in profile.frozen:
            if name in task.materials:
                assert texts[name] == task.materials[name], f"{task.task_id}/{name}"


def test_reverting_the_edit_log_reproduces_the_single_turn_task(built):
    """Design 2.2, from the emitted record rather than from the build's own verdict."""
    from procarena.common import edits as edit_ops

    _, results = built
    for task, outcome in results:
        record = outcome.record
        texts = {"prompt": record["multiturn_prompt"], **record["_material_texts"]}
        for layer in reversed(record["_edit_log"]):
            for name in list(texts):
                items = tier._edits_of(layer, name)
                if items:
                    texts[name] = edit_ops.revert(texts[name], items)
        assert texts.pop("prompt") == task.prompt, task.task_id
        for name, text in texts.items():
            assert text == task.materials[name], f"{task.task_id}/{name}"


def test_something_actually_moved(built):
    """A task whose artifacts are byte-identical to its parent is not perturbed."""
    _, results = built
    for task, outcome in results:
        record = outcome.record
        shipped = {"prompt": record["multiturn_prompt"], **record["_material_texts"]}
        original = {"prompt": task.prompt, **task.materials}
        assert any(shipped[name] != original[name] for name in shipped), task.task_id


def _written(record, task, root):
    """The task as `multi build` would have written it, so `tier` reads real files."""
    pipeline.write(root, Outcome(task_id=task.task_id, dialect=task.dialect,
                                 scenario=task.scenario, status="ok",
                                 record=dict(record)))
    return root / "tasks" / task.task_id


def test_the_tier_transform_drops_one_operator_and_keeps_the_rest(built, tmp_path):
    _, results = built
    for task, outcome in results:
        source = _written(outcome.record, task, tmp_path / "full")
        result = tier.one(source, tmp_path / "z0" / task.task_id, "contradiction")
        derived = json.loads(
            (tmp_path / "z0" / task.task_id / "task.json").read_text())
        assert all(entry["op"] != "contradiction" for entry in derived["oracle"])
        assert derived["multi_turn"]["tier"] == "no-contradiction"
        assert derived["multi_turn"]["counts"]["contradiction"] == 0
        assert result["entries"] == len(derived["oracle"])


def test_dropping_every_operator_restores_the_single_turn_task(built, tmp_path):
    """The cheapest smoke test of P4: tier transforms in a row are a full revert."""
    _, results = built
    for task, outcome in results:
        source = _written(outcome.record, task, tmp_path / "run")
        for index, op in enumerate(("contradiction", "env_contradiction", "mask",
                                    "jargon", "reasoning", "commonsense")):
            target = tmp_path / f"step{index}" / task.task_id
            tier.one(source, target, op)
            source = target
        final = json.loads((source / "task.json").read_text())
        assert final["oracle"] == []
        assert final["multiturn_prompt"] == task.prompt, task.task_id
        for name, text in task.materials.items():
            assert (source / name).read_text() == text, f"{task.task_id}/{name}"


def test_an_inserted_statement_is_its_own_paragraph(built):
    """`slots.md` ends with no newline, and an insertion there used to run straight on
    from the last slot's description -- one sentence, two authors."""
    for task, outcome in built[1]:
        record = outcome.record
        texts = {"prompt": record["multiturn_prompt"], **record["_material_texts"]}
        for layer in record["_edit_log"]:
            if layer["op"] != "contradiction":
                continue
            for item in layer["edits"]:
                if item["start"] != item["end"]:
                    continue
                before = texts[item["surface"]][:item["result_start"]]
                assert (not before or before.endswith("\n")
                        or item["replacement"].startswith("\n")), \
                    f"{task.task_id}: inserted statement is glued to {before[-40:]!r}"
