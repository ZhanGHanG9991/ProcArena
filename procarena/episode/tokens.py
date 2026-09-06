"""One task's token bill, shaped for the episode record.

The block is deliberately **solver-first**.  The top-level `input_tokens` /
`output_tokens` / `cost_usd` are the solver's alone, because the solver is the thing under
test and the harness's own calls are benchmark infrastructure: charging F1, F2 and the
Selector to the solver would make a solver that asks more questions look more expensive at
the API, which is a real effect and exactly the wrong one to conflate with question
efficiency (user-simulator design 5).  The harness is reported beside it, and `total` adds
the two for anyone who wants the run's actual bill.

Two numbers next to each other need saying out loud, because they measure different
things and one column would hide it:

* `input_tokens` is the **sum over turns**, and a multi-turn episode re-sends its whole
  transcript every turn, so it grows with the square of the step count.  That is the real
  cost of multi-turn interaction and it is reported as such, unnormalised.
* `max_input_tokens` is the largest single context the solver ever sent -- the size of the
  conversation at its widest, which is the number a context-window question wants.
"""

from __future__ import annotations

SOLVER = "solver"


def block(ledger, *, cached_calls: int = 0) -> dict:
    """The `tokens` block of an episode record, out of that task's own `Ledger`."""
    snapshot = ledger.snapshot()
    roles = snapshot.get("by_role") or {}
    solver = roles.get(SOLVER) or _empty()
    harness = _sum(value for name, value in roles.items() if name != SOLVER)

    out = dict(solver)
    # Turns, not calls: an attempt that billed and came back empty was retried, so it is
    # spend without a turn.  Counting it as one would inflate the very number a reader
    # divides by to get "tokens per turn".
    out["turns"] = solver["calls"] - solver.get("wasted_calls", 0)
    out["cache_sources"] = snapshot.get("cache_sources") or {}
    out["wasted"] = snapshot.get("wasted") or _empty()
    out["harness"] = harness
    out["total"] = _sum([solver, harness])
    if cached_calls:
        # Replays off the disk cache, which cost this run nothing and are therefore in no
        # ledger. Present only when there were some, so a production run is unchanged.
        out["cached_calls"] = cached_calls
    return out


KEYS = ("calls", "wasted_calls", "input_tokens", "output_tokens",
        "cached_input_tokens", "cache_write_tokens", "uncached_input_tokens")


def _empty() -> dict:
    return {**{key: 0 for key in KEYS}, "max_input_tokens": 0, "cost_usd": 0.0}


def _sum(slots) -> dict:
    slots = list(slots)
    out = _empty()
    for slot in slots:
        for key in KEYS:
            out[key] += slot.get(key, 0)
        out["max_input_tokens"] = max(out["max_input_tokens"],
                                      slot.get("max_input_tokens", 0))
        out["cost_usd"] += slot.get("cost_usd", 0.0)
    out["cost_usd"] = round(out["cost_usd"], 4)
    return out


def add(into: dict, block_: dict) -> dict:
    """Accumulate one record's `tokens` block into a running total, for the reports."""
    for key in KEYS:
        into[key] = into.get(key, 0) + block_.get(key, 0)
    into["turns"] = into.get("turns", 0) + block_.get("turns", 0)
    into["max_input_tokens"] = max(into.get("max_input_tokens", 0),
                                   block_.get("max_input_tokens", 0))
    into["cost_usd"] = round(into.get("cost_usd", 0.0)
                             + block_.get("cost_usd", 0.0), 4)
    for side in ("harness", "total", "wasted"):
        part = block_.get(side)
        if part:
            slot = into.setdefault(side, _empty())
            for key in KEYS:
                slot[key] = slot.get(key, 0) + part.get(key, 0)
            slot["cost_usd"] = round(slot.get("cost_usd", 0.0)
                                     + part.get("cost_usd", 0.0), 4)
    return into


def zero() -> dict:
    """A running total to `add` into."""
    return {**_empty(), "turns": 0}
