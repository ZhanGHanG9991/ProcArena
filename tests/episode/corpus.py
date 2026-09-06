"""Which multi-turn run a task id lives in.

These tests want a *mixed-scenario* corpus: one that holds `postgres_a2_000` and
`postgres_b3_000` at once, so a single fixture can exercise the A2 mask path and the B3
diff path.  The delivered corpus is exactly that corpus, only split one run per
sub-scenario (`results/multiturn/mtf-<sc>`, the links `scripts/link_corpus.sh` makes), so
the run is a function of the task id rather than a constant.

Nothing here selects tasks by hand: `ids()` is every task on disk, in id order.
"""

from __future__ import annotations

from procarena.episode import task as task_module

SCENARIOS = ("a1", "a2", "a3", "a4", "a5", "b1", "b3", "b4")

MULTI_PREFIX = "mtf"
SINGLE_PREFIX = "filtered"


def scenario_of(task_id: str) -> str:
    """`postgres_b3_007` -> `b3`.  The id carries dialect, scenario and index."""
    parts = task_id.split("_")
    return parts[1] if len(parts) > 2 else ""


def run(task_id: str, *, stage: str = "multi") -> str:
    prefix = MULTI_PREFIX if stage == "multi" else SINGLE_PREFIX
    return f"{prefix}-{scenario_of(task_id)}"


def load(task_id: str, *, stage: str = "multi", **kwargs):
    return task_module.load(run(task_id, stage=stage), task_id, stage=stage, **kwargs)


def ids(*, stage: str = "multi", scenarios: tuple[str, ...] = SCENARIOS) -> list[str]:
    """Every task id the delivered corpus holds, or an empty list if it is not linked.

    Empty rather than raising: an unlinked corpus should leave these parametrised tests
    with nothing to run, not break collection for the whole suite.
    """
    prefix = MULTI_PREFIX if stage == "multi" else SINGLE_PREFIX
    found: list[str] = []
    for scenario in scenarios:
        try:
            found += task_module.ids(f"{prefix}-{scenario}", stage=stage)
        except task_module.NotLoadable:
            continue
    return sorted(found)


def first(scenario: str, *, stage: str = "multi") -> str:
    """The lowest task id in one sub-scenario, for a test that needs just one of them."""
    found = ids(stage=stage, scenarios=(scenario,))
    return found[0] if found else f"postgres_{scenario}_000"


# One representative task per sub-scenario, for the tests that need a single concrete
# task rather than the whole corpus.  Resolved from what is on disk rather than written
# down, so resampling the corpus does not leave a test pointing at a task id that no
# longer exists.
B1 = first("b1")
B3 = first("b3")
A2 = first("a2")
