"""One module per sub-scenario, and the registry that finds it.

Every recipe exposes the same four names, and the pipeline knows nothing else about it:

    CONTRACT      the subtraction contract handed to the prompt writer (design 3, 4)
    applicable()  T0 -- can this base task carry the scenario at all?
    build()       T1 + T2 -- the materials, and the identity check that ties them to gold
    check_prompt()  optional, mechanical checks on what T3 wrote (only A2 has one)
    SKIP_T3       optional; the prompt is written without a model call (A1, B3), by
                  `frame()` when the recipe defines it and as the well-rounded prompt
                  unchanged when it does not
"""

from __future__ import annotations

from . import a1, a2, a3, a4, a5, b1, b2, b3, b4, c1, c2

RECIPES = {
    "a1": a1, "a2": a2, "a3": a3, "a4": a4, "a5": a5,
    "b1": b1, "b2": b2, "b3": b3, "b4": b4, "c1": c1, "c2": c2,
}

# Nothing is reserved any more: a1 and b2 gained records (scripts/derive_datasets.py) and
# recipes.  Kept as a name so the stage's vocabulary does not change.
RESERVED: tuple[str, ...] = ()


def recipe(scenario: str):
    if scenario in RESERVED:
        raise KeyError(f"{scenario} is reserved and has no recipe yet")
    try:
        return RECIPES[scenario]
    except KeyError:
        raise KeyError(f"no single-turn recipe for scenario {scenario!r}") from None
