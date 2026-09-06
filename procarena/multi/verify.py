"""P4 -- revert and verify. Where this stage's correctness actually lives.

It is **one operation for all nine recipes**: apply every recorded edit in reverse and
assert the result is byte-identical to the single-turn artifact.  That subsumes every
identity check single-turn already ran -- if the artifact reverts exactly, `substitute`,
`splice`, `unmutate` and the coverage inventory all still hold, because they held on that
exact byte string an hour ago.

Reversion runs **layer by layer, newest first**, rather than through one flattened edit
log expressed in the original text's coordinates.  That is deliberate: an operator sees
the text the previous operator produced, so a contradiction can legitimately land inside a
span that jargon rewrote, and a flattened log has no honest way to say that.  Each layer's
edits are recorded against the exact string they were applied to, and reverting them in
that order is exact by construction.  `single/recipes/b3.py` already reverts its syntax
and semantic draws this way.
"""

from __future__ import annotations

from dataclasses import dataclass, field

from ..common import edits as edit_ops
from .ops import commonsense, contradict, env_contradict, jargon, mask, reasoning
from .oracle import Entry, InvalidEntry, validate_all


@dataclass
class Layer:
    """One operator's output, in the coordinates of the text it was applied to."""

    op: str
    edits: list = field(default_factory=list)

    def for_surface(self, name: str) -> list:
        return [item for item in self.edits if item.surface == name]


@dataclass
class Verdict:
    status: str = ""
    detail: str = ""

    @property
    def failed(self) -> bool:
        return bool(self.status)


def revert_all(after: dict[str, str], layers: list[Layer]) -> dict[str, str]:
    """Undo every recorded edit, newest layer first."""
    out = dict(after)
    for layer in reversed(layers):
        for name in list(out):
            items = layer.for_surface(name)
            if items:
                out[name] = edit_ops.revert(out[name], items)
    return out


def check(task, profile, before: dict[str, str], after: dict[str, str],
          layers: list[Layer], entries: list[Entry]) -> Verdict:
    # 1. Reversion. Non-retryable: a recorded edit that does not invert is a builder bug,
    #    and retrying fails again more expensively.
    restored = revert_all(after, layers)
    for name, original in before.items():
        if restored.get(name) != original:
            return Verdict("revert_mismatch",
                           f"{name} did not revert to its single-turn form "
                           f"({_first_difference(original, restored.get(name, ''))})")

    # 2. The frozen list, byte for byte.
    for name in profile.frozen:
        if name in before and after.get(name) != before.get(name):
            return Verdict("frozen_artifact_modified",
                           f"{name} is frozen for this scenario and was modified")

    # 3. The per-operator postconditions of design 4.
    primary = profile.jargon_surface or profile.surfaces[0]
    problem = jargon.verify(before.get(primary, ""), after.get(primary, ""), entries, task)
    problem = problem or commonsense.verify(after, entries, task)
    problem = problem or reasoning.verify(after, entries, task)
    problem = problem or mask.verify(after, entries, task)
    problem = problem or contradict.verify(after, entries, task)
    problem = problem or env_contradict.verify(after, entries, task)
    if problem:
        return Verdict("perturbation_not_load_bearing", problem)

    # 4. The scenario's own extra assertion, at most one short one per profile.
    for extra in profile.checks:
        problem = extra(task, before, after, entries)
        if problem:
            return Verdict("perturbation_not_load_bearing", f"{profile.scenario}: {problem}")

    # 5. The oracle is well-formed, and every entry can claim to be load-bearing.
    try:
        validate_all(entries, claims_declared=len(profile.claims))
    except InvalidEntry as error:
        return Verdict("perturbation_not_load_bearing", str(error))
    return Verdict()


def _first_difference(left: str, right: str) -> str:
    for index, (a, b) in enumerate(zip(left, right)):
        if a != b:
            return (f"first difference at byte {index}: expected {left[index:index + 40]!r}, "
                    f"got {right[index:index + 40]!r}")
    return f"lengths differ: {len(left)} vs {len(right)}"
