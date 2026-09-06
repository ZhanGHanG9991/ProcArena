"""Prompt segmentation, against the prompts the single-turn stage actually wrote.

Design 2.4 freezes the signature and the submission-format instruction, and design 3 makes
`Surface.editable` the only difference between perturbing a prompt and perturbing a file.
The check that matters is therefore not that the regexes compile -- it is that they find
both landmarks in every prompt the pipeline will be asked to perturb, and that an edit
overlapping a frozen span is refused rather than quietly applied.
"""

from __future__ import annotations

import pytest

from procarena.common.edits import Edit
from procarena.multi import singleturn, surfaces

# Historical construction runs, not shipped: these assert that *every* prompt segments,
# which holds on the corpora they were written against.  On the delivered corpus a
# prompt that cannot be segmented is a designed P0 drop (`prompt_not_segmentable`), so
# the delivered-corpus guard is `test_units_filtered.py`, which tolerates that rate.
RUNS = ("st01", "st04")
# B3 is the one scenario whose prompt is the untouched well-rounded prompt and whose
# surfaces are its report files instead (design 6.6).  It is never segmented, and several
# base prompts do not name the procedure's parameter list at all, so it is excluded here
# rather than tolerated in the regex.
NOT_A_PROMPT_SURFACE = ("b3",)


def _tasks():
    found = []
    for run in RUNS:
        try:
            found += singleturn.load(run)
        except SystemExit:
            continue
    if not found:
        pytest.skip(f"none of {RUNS} is on disk; see test_units_filtered.py")
    return found


def test_every_prompt_that_can_be_a_surface_segments():
    checked = 0
    for task in _tasks():
        if task.scenario in NOT_A_PROMPT_SURFACE:
            continue
        surface = surfaces.segment_prompt(task.prompt)
        kinds = {span.kind for span in surface.frozen}
        assert kinds == {"signature", "submission"}, task.task_id
        assert surface.editable, f"{task.task_id}: nothing left to perturb"
        checked += 1
    assert checked >= 20, "the st01/st04 corpora should be on disk for this test"


def test_the_signature_is_inside_a_frozen_span():
    for task in _tasks():
        if task.scenario in NOT_A_PROMPT_SURFACE:
            continue
        surface = surfaces.segment_prompt(task.prompt)
        signature = next(span for span in surface.frozen if span.kind == "signature")
        assert "sp(" in surface.text[signature.start:signature.end].replace(" ", "")


def test_an_edit_overlapping_a_frozen_span_is_refused():
    task = next(t for t in _tasks() if t.scenario == "a5")
    surface = surfaces.segment_prompt(task.prompt)
    signature = next(span for span in surface.frozen if span.kind == "signature")
    intruding = Edit(start=signature.start + 1, end=signature.end - 1,
                     original="x", replacement="y", surface="prompt")
    assert not surface.accepts(intruding)


def test_a_file_surface_is_editable_end_to_end():
    surface = surfaces.whole("notes.md", "hello\nworld\n", "notes")
    assert surface.accepts(Edit(start=0, end=5, original="hello", replacement="hi"))
    assert not surface.frozen


def test_a_prompt_with_no_submission_instruction_is_not_segmentable():
    with pytest.raises(surfaces.NotSegmentable):
        surfaces.segment_prompt("Implement sp(a integer). Good luck.")
