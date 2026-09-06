"""Live-database execution, one module per dialect.

`trace` is the whole interface: create the procedures, run a sequence of calls from a
fresh database, and report per call whether it executed and what state it left behind.
S4 uses it to accept or reject a call; EX uses it to compare a candidate against the gold.
Both need the *same* notion of state, which is why there is one function and not two.
"""

from __future__ import annotations

from .base import CallOutcome, Observation, TableRows, Trace

_BACKENDS: dict = {}


def backend(dialect: str):
    """The execution backend for a dialect, imported lazily.

    Lazily because importing the Oracle backend costs an `oracledb` import and a thin-mode
    initialisation, and a PostgreSQL-only run should not pay for it.
    """
    if dialect not in _BACKENDS:
        if dialect == "postgres":
            from . import postgres as module
        elif dialect == "oracle":
            from . import oracle as module
        else:
            raise ValueError(f"unknown dialect: {dialect}")
        _BACKENDS[dialect] = module
    return _BACKENDS[dialect]


def loaded() -> dict:
    """The backends this process actually imported.

    Not the same set as the dialects being built: C2's tier-1 check compiles the source
    procedure against the *counterpart* server, so a PostgreSQL run can leave Oracle
    worker schemas behind. Cleaning up by task dialect would miss exactly those.
    """
    return dict(_BACKENDS)


__all__ = ["CallOutcome", "Observation", "TableRows", "Trace", "backend", "loaded"]
