"""What a trace is, and how a database state is reduced to one comparable value."""

from __future__ import annotations

import hashlib
from dataclasses import dataclass, field


@dataclass(frozen=True)
class CallOutcome:
    index: int
    call: str
    ok: bool
    error: str
    state: str        # state hash after this call; the previous state if it failed
    changed: bool     # whether it moved the cumulative state at all
    # Per-table hashes behind `state`. Nothing in base-task construction reads them; B3's
    # symptom report does, because "which tables hold unexpected values" is exactly the
    # granularity the single-turn design says a bug report may go to and no further.
    tables: dict = field(default_factory=dict)


@dataclass
class Trace:
    """The result of running one call sequence against one procedure, from a fresh start."""

    create_error: str | None = None
    initial_state: str = ""
    initial_tables: dict = field(default_factory=dict)
    outcomes: list[CallOutcome] = field(default_factory=list)

    @property
    def ok(self) -> bool:
        return self.create_error is None

    @property
    def states(self) -> list[str]:
        """The cumulative state after each call -- the sequence EX compares."""
        return [outcome.state for outcome in self.outcomes]


@dataclass(frozen=True)
class TableRows:
    """One table's contents, as a person would have to read them."""

    columns: list[str]
    rows: list[tuple]


@dataclass
class Observation:
    """One call run against one procedure from a fresh start, with the rows on both sides.

    A3's examples are the only thing that needs this: an example is a call plus what it
    did, and "what it did" is a row-level delta, not a hash.
    """

    create_error: str | None = None
    ok: bool = False
    error: str = ""
    before: dict = field(default_factory=dict)   # table -> TableRows
    after: dict = field(default_factory=dict)


def table_hashes(tables: list[tuple[str, list | None]]) -> dict:
    """`state_hash` per table, so two states can be compared table by table."""
    return {name: state_hash([(name, rows)]) for name, rows in tables}


def state_hash(tables: list[tuple[str, list | None]]) -> str:
    """One value standing for the whole database.

    Per table, the *multiset* of rows: SELECT promises no row order, so the rows are
    sorted by their repr before hashing.  Sorting the reprs rather than the tuples also
    sidesteps Python's refusal to order mixed types, which real corpus rows contain.

    A table that could not be read hashes as a distinct marker rather than as empty, so a
    permission or lock problem can never be mistaken for "the procedure deleted everything".
    """
    digest = hashlib.sha256()
    for name, rows in tables:
        digest.update(name.encode("utf-8"))
        if rows is None:
            digest.update(b"\x00<unreadable>")
            continue
        for row in sorted(repr(row) for row in rows):
            digest.update(b"\x01")
            digest.update(row.encode("utf-8", "replace"))
    return digest.hexdigest()


@dataclass
class Measure:
    """One procedure run over one call sequence on a *scaled* copy of the database, timed.

    B2 is the only consumer (single-turn design 4, B2).  EX compares states and never
    looks at the clock; a performance criterion needs the clock *and* a deterministic
    account of the work done, so both are recorded.  `work` is the backend's own vector
    -- PostgreSQL counts table accesses, tuples and rows written from
    `pg_stat_xact_user_tables`; Oracle counts SQL executions and logical reads from
    `v$mystat` -- and `WORK_MEASURE` on each backend names the scalar the criterion uses.

    `final_state` is the state hash after the last call, so a faster candidate can be
    held to having done the same thing on the scaled data it was timed on.
    """

    create_error: str | None = None
    ok: bool = False
    error: str = ""                      # the first call that failed, when not ok
    seconds: float = 0.0                 # the calls, summed; wall clock, client side
    work: dict = field(default_factory=dict)
    scaled: dict = field(default_factory=dict)   # table -> multiplier actually applied
    final_state: str = ""
    per_call: list = field(default_factory=list)  # {"seconds", "work", "ok"} per call
