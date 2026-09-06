"""One invertible span edit, and the two operations every stage does with a list of them.

`single/mutate.py` needed this first: B3 is tied to the gold by
`unmutate(buggy, mutations) == gold`, character-exact, and a reversal that is merely
close reports a builder bug as a solver failure.  The multi-turn stage then made the same
property its whole correctness story -- multi-turn design 2.2 makes *every* perturbation a
recorded, invertible span edit so that P4 is one operation: revert everything, assert
byte-equality.

So the mechanics live here once and both stages import them.  `mutate.Mutation` is an
`Edit` plus the rule and family that drew it; a multi-turn `Edit` is one plus the surface
it was applied to.  Nothing else differs, and in particular the ordering subtlety in
`revert` is paid for once.

Coordinates.  An edit records two ranges: `start`/`end` into the text it was *applied to*,
and `result_start`/`result_end` into the text it *produced*.  A list of edits is therefore
only meaningful against the exact string it was applied to, which is why callers that
perturb in several passes revert pass by pass, newest first, rather than trying to express
a later pass in an earlier pass's coordinates.  `single/recipes/b3.py` already does this
with its syntax and semantic draws.
"""

from __future__ import annotations

from dataclasses import dataclass


@dataclass
class Edit:
    """A span of text, what was there, and what replaced it."""

    start: int             # into the text it was applied to
    end: int
    original: str
    replacement: str
    surface: str = ""      # a filename, or "prompt"; unused by the single-turn stage
    result_start: int = 0  # into the text it produced
    result_end: int = 0

    @property
    def is_insertion(self) -> bool:
        return self.start == self.end


def apply(text: str, items: list) -> str:
    """Apply edits bottom-up and record where each one landed.

    Bottom-up so an earlier edit's span is still valid when a later one is written; the
    result positions are then a separate left-to-right pass accumulating the shift the
    earlier edits introduced.
    """
    _reject_overlaps(items)
    out = text
    for item in sorted(items, key=lambda edit: -edit.start):
        out = out[:item.start] + item.replacement + out[item.end:]
    shift = 0
    for item in sorted(items, key=lambda edit: edit.start):
        item.result_start = item.start + shift
        item.result_end = item.result_start + len(item.replacement)
        shift += len(item.replacement) - (item.end - item.start)
    return out


def revert(text: str, items: list) -> str:
    """Put every edited span back. The exact inverse of `apply`.

    The secondary sort key is not decoration.  Two edits that both delete -- `END IF` and
    the `;` right after it -- collapse to the same zero-width result position, and
    restoring them in the wrong order writes `;END IF` where the gold had `END IF;`.  The
    span that was later in the original text has to go back first.
    """
    out = text
    for item in sorted(items, key=lambda edit: (-edit.result_start, -edit.start)):
        out = out[:item.result_start] + item.original + out[item.result_end:]
    return out


def _reject_overlaps(items: list) -> None:
    """Overlapping edits have no well-defined inverse, so they are a caller bug.

    Two *insertions* at the same point are the one zero-width case that is legal: they do
    not overlap, they abut, and `revert`'s secondary key puts them back in order.
    """
    ordered = sorted(items, key=lambda edit: (edit.start, edit.end))
    for left, right in zip(ordered, ordered[1:]):
        if right.start < left.end:
            raise ValueError(
                f"overlapping edits: [{left.start}, {left.end}) and "
                f"[{right.start}, {right.end})")
