"""Each profile's extractor against the corpus multi-turn will actually be built from.

`test_units.py` reads `st04`, and that is worth keeping -- it pins that the older layouts
still parse.  It is not enough on its own, and this file exists because of how it was not
enough.

`st04` was built before `ab84aac`, which made the single-turn request colloquial (T2/T4)
and required B1's ticket to be "continuous prose, **not** a numbered list".  Three
extractors were reading a numbered list or a `## Example k` heading that the current
recipes no longer emit.  Every `st04` assertion still passed, because `st04` is frozen at
the layout they were written against, while on the 840 delivered tasks A3 extracted zero
units on 118 of 120, A5 on 110 of 120, and B1 on 120 of 120 -- three sub-scenarios that
would have produced nothing at all.

The guard implementation 10 promised only works if it points at the corpus in hand, so
this one does.
"""

from __future__ import annotations

import pathlib

import pytest

from procarena.multi import pipeline, profiles, singleturn
from procarena.multi.profiles import sites
from procarena.multi.surfaces import PROMPT

SCENARIOS = ("a1", "a2", "a3", "a4", "a5", "b1", "b3", "b4")

# The share of a scenario's tasks that must yield at least one unit.  Not 100%: a prompt
# whose signature or submission instruction cannot be located drops at P0 by design
# (design 3.2, `prompt_not_segmentable`), and B4's shortest prompts state too little to
# perturb.  Measured on the delivered corpus the worst scenario is B4 at 113/120.
FLOOR = 0.90


def _tasks(scenario):
    try:
        found = singleturn.load(f"filtered-{scenario}")
    except SystemExit:
        pytest.skip(f"filtered-{scenario} is not on disk")
    if not found:
        pytest.skip(f"filtered-{scenario} is empty")
    return found


@pytest.mark.parametrize("scenario", SCENARIOS)
def test_the_delivered_corpus_yields_units(scenario):
    tasks = _tasks(scenario)
    with_units, segmentable = 0, 0
    for task in tasks:
        profile = profiles.profile(task.scenario, task.variant)
        try:
            loaded = pipeline.load_surfaces(task, profile)
        except Exception:          # noqa: BLE001 -- P0 drops these on purpose
            continue
        segmentable += 1
        if pipeline.all_units(pipeline.extract_units(loaded, profile, task)):
            with_units += 1
    assert segmentable, f"{scenario}: no task in the delivered corpus even segmented"
    share = with_units / len(tasks)
    assert share >= FLOOR, (
        f"{scenario}: only {with_units}/{len(tasks)} tasks yield any unit "
        f"({share:.0%} < {FLOOR:.0%}) -- the extractor and the single-turn layout have "
        f"come apart again")


def test_a3s_contradiction_site_is_inside_an_editable_region():
    """`end_of_editable`, not `end_of_surface`.

    A3's submission instruction sits at the *end* of the prompt in most tasks and is
    frozen by segmentation, so `len(text)` -- which is what `end_of_surface` returns --
    is inside a frozen span and every contradiction would be rejected.  Measured on this
    corpus: 91 of 118 segmentable A3 prompts end that way.
    """
    locate = sites.end_of_editable(PROMPT)
    pool = _tasks("a3")
    checked = 0
    for task in pool:
        profile = profiles.profile(task.scenario, task.variant)
        try:
            loaded = pipeline.load_surfaces(task, profile)
        except Exception:          # noqa: BLE001
            continue
        surface = loaded[PROMPT]
        at = locate(loaded, {}, None)
        assert at is not None, task.task_id
        assert any(span.start <= at <= span.end for span in surface.editable), \
            f"{task.task_id}: the site at {at} is outside every editable region"
        checked += 1
    # A share of the pool rather than an absolute count: the shipped corpus is a sample,
    # and a floor written against 118 tasks would fail on any smaller one for a reason
    # that has nothing to do with what this test checks.  The tolerated remainder is the
    # designed P0 drop (`prompt_not_segmentable`), which is what the `continue` above
    # swallows.
    assert checked >= max(1, round(0.8 * len(pool))), \
        f"only {checked} of {len(pool)} a3 prompts were segmentable"


def test_a5s_component_check_accepts_the_unperturbed_task():
    """A profile check must reject perturbations, never its own parent.

    `components_still_named` read the prompt alone.  The T2/T4 registers stopped the
    prompt from spelling out `sp_part1` -- it points at `components.sql` instead -- so the
    check failed on 89 of 120 *unperturbed* A5 tasks, which is P4 rejecting the
    single-turn task it was handed.  A check that fails before anything has been done to
    the document is measuring the wrong thing, whatever it says about the corpus.
    """
    from procarena.multi.profiles.a5 import components_still_named

    for task in _tasks("a5"):
        before = {PROMPT: task.prompt, **task.materials}
        problem = components_still_named(task, before, before, [])
        assert not problem, f"{task.task_id}: {problem}"


@pytest.mark.parametrize("scenario", SCENARIOS)
def test_the_delivered_corpus_builds_offline(scenario, tmp_path):
    """P0 through P4 over the delivered corpus, against `fake.py`.

    `test_pipeline.py` does this for `st04`; this is the same assurance for the tasks a
    run will actually be built from, and it is what caught the A5 check above -- a
    profile can extract units perfectly and still drop every record at P4.  Three tasks
    per scenario keeps it under a second; the extraction guard above covers all 840.
    """
    from procarena.common.config import Config
    from procarena.common.journal import Journal
    from procarena.multi import pipeline as multi_pipeline
    from tests.multi.fake import FakeClient

    config = Config.from_env()
    config.material_retries = 1
    # `surface_too_small` and `prompt_not_segmentable` are P0 declining to perturb a task
    # that has nothing to perturb (design 3.2); everything after P0 is a real failure.
    expected = {"surface_too_small", "prompt_not_segmentable"}
    failures = []
    for task in _tasks(scenario)[:3]:
        outcome = multi_pipeline.build(task, FakeClient(config), config,
                                       Journal(tmp_path / f"{task.task_id}.jsonl"))
        if not outcome.ok and outcome.status not in expected:
            failures.append((task.task_id, outcome.status, outcome.detail[:160]))
    assert not failures, failures


def test_every_built_task_records_the_parent_it_came_from():
    """Provenance is a recorded field, not an inference from equal ids.

    `multi/pipeline.emit` writes `multi_turn.single_run` / `single_task`, and the pairing
    of a multi-turn result against its single-turn baseline rests entirely on them.  The
    ids happen to coincide today, which is exactly what makes the omission invisible:
    a report keyed on `task_id` keeps working right up until a run is renamed or sharded,
    and then pairs the wrong tasks rather than failing.
    """
    import json as _json

    root = pathlib.Path(__file__).resolve().parents[2] / "results" / "multiturn"
    runs = [d for d in sorted(root.glob("mtp-*")) if (d / "tasks").is_dir()]
    if not runs:
        pytest.skip("no built multi-turn run on disk")
    checked = 0
    for run in runs:
        for folder in sorted((run / "tasks").iterdir()):
            manifest = folder / "task.json"
            if not manifest.is_file():
                continue
            block = _json.loads(manifest.read_text(encoding="utf-8")).get("multi_turn")
            assert block, f"{run.name}/{folder.name}: no multi_turn block"
            parent_run = block.get("single_run")
            parent_task = block.get("single_task")
            assert parent_run and parent_task, \
                f"{run.name}/{folder.name}: provenance is empty ({block.get('single_run')!r}, {block.get('single_task')!r})"
            parent = (root.parent / "singleturn" / parent_run / "tasks" / parent_task
                      / "task.json")
            assert parent.is_file(), \
                f"{run.name}/{folder.name} names a parent that is not on disk: {parent}"
            checked += 1
    assert checked, "no task carried provenance"


def test_b4_units_clear_its_count_thresholds():
    """B4's counts turn on how many requirement units survive the frozen-span filter.

    Blank lines alone left 32 of 120 tasks below the jargon threshold and 7 with no unit
    at all, which is where its 1.3 oracle entries per task came from.
    """
    from procarena.common.config import Config
    from procarena.multi import pipeline as multi_pipeline

    config = Config.from_env()
    thin = 0
    for task in _tasks("b4"):
        profile = profiles.profile(task.scenario, task.variant)
        try:
            loaded = multi_pipeline.load_surfaces(task, profile)
        except Exception:          # noqa: BLE001
            continue
        units = multi_pipeline.all_units(
            multi_pipeline.extract_units(loaded, profile, task))
        counts, _ = profile.counts.resolve(units, config, task)
        if sum(counts.values()) < 3:
            thin += 1
    assert thin == 0, f"{thin} b4 tasks still resolve to fewer than three perturbations"
