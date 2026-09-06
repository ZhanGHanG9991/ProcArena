"""`revert(apply(t, e)) == t` is the property the whole multi-turn stage rests on.

Design 2.2 makes every perturbation a recorded, invertible span edit precisely so that P4
is one operation.  The cases below are the ones that break a naive implementation:
adjacent deletes that collapse to the same result position, zero-width insertions, and a
mixture of the two.
"""

from __future__ import annotations

import random

import pytest

from procarena.common.edits import Edit, apply, revert

TEXT = "the quick brown fox jumps over the lazy dog\nand then it stops.\n"


def _edit(text, start, end, replacement):
    return Edit(start=start, end=end, original=text[start:end], replacement=replacement)


def test_round_trip_single():
    edits = [_edit(TEXT, 4, 9, "slow")]
    assert revert(apply(TEXT, edits), edits) == TEXT


def test_round_trip_adjacent_deletes():
    """The ordering case `unmutate`'s comment describes: two deletes collapse to the
    same zero-width result position, and the later span has to go back first."""
    edits = [_edit(TEXT, 4, 10, ""), _edit(TEXT, 10, 16, "")]
    perturbed = apply(TEXT, edits)
    assert perturbed == "the fox jumps over the lazy dog\nand then it stops.\n"
    assert edits[0].result_start == edits[1].result_start == 4
    assert revert(perturbed, edits) == TEXT


def test_round_trip_zero_width_insertions():
    edits = [Edit(start=0, end=0, original="", replacement="NOTE. "),
             Edit(start=43, end=43, original="", replacement="AND. ")]
    perturbed = apply(TEXT, edits)
    assert perturbed.startswith("NOTE. ")
    assert revert(perturbed, edits) == TEXT


def test_round_trip_insertion_abutting_a_replacement():
    edits = [_edit(TEXT, 4, 9, "brisk"),
             Edit(start=9, end=9, original="", replacement=" (sic)")]
    assert revert(apply(TEXT, edits), edits) == TEXT


def test_overlapping_edits_are_refused():
    with pytest.raises(ValueError):
        apply(TEXT, [_edit(TEXT, 4, 12, "x"), _edit(TEXT, 8, 16, "y")])


def test_round_trip_random():
    rng = random.Random(7)
    for _ in range(200):
        cuts = sorted(rng.sample(range(len(TEXT)), 6))
        edits = [_edit(TEXT, a, b, rng.choice(["", "X", "much longer text"]))
                 for a, b in zip(cuts[::2], cuts[1::2])]
        assert revert(apply(TEXT, edits), edits) == TEXT


def test_layers_revert_newest_first():
    """Two passes, the second recorded against what the first produced."""
    first = [_edit(TEXT, 4, 9, "brisk")]
    middle = apply(TEXT, first)
    second = [_edit(middle, 0, 3, "one")]
    last = apply(middle, second)
    assert revert(revert(last, second), first) == TEXT
