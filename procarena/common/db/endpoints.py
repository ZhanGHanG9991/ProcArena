"""Spreading workers over several database instances.

One instance is the bottleneck for whichever stage is database-bound.  Measured on this
tree, that is **not** construction: summing `model_call` seconds against task wall clock
over `results/singleturn/st01`, 26 tasks spend 5850 s of 5856 s waiting on a model and
6 s in the database, so spreading them buys 0.1% and nothing else.  It is `episode grade`
that this exists for -- EX makes no model call at all, so the database is the whole job.

The mechanism is horizontal: run N identical instances on several ports (see
`scripts/start_databases.sh`; each holds a full copy of the corpus, so they are replicas
rather than shards) and give each worker thread one of them.  **A worker keeps the same
endpoint for its whole life**, which matters because per-worker scratch schemas live on
one server -- a thread that moved between ports would look for a schema that was created
somewhere else.

Configuration is one environment variable per dialect, and a single port is just the
one-element case, so nothing changes for a single-instance setup:

    PROCARENA_PG_PORTS=5432,5433,5435      # or a range: 5432-5434
    PROCARENA_ORACLE_PORTS=1521-1522

If unset, the existing PROCARENA_PG_PORT / PROCARENA_ORACLE_PORT is used, unchanged.
"""

from __future__ import annotations

import itertools
import os
import threading

_local = threading.local()
_slots_lock = threading.Lock()
_slots_counter = itertools.count()


def slot() -> int:
    """A stable small index for the calling thread, assigned in order of first use.

    Held in thread-local storage rather than a dict keyed by `threading.get_ident()`:
    CPython reuses an ident once a thread has finished, so a dict would hand a new thread
    the slot of a dead one and quietly grow forever in a long run.
    """
    value = getattr(_local, "slot", None)
    if value is None:
        with _slots_lock:
            value = _local.slot = next(_slots_counter)
    return value


def parse_ports(spec: str) -> list[int]:
    """`5432`, `5432,5433`, `5432-5434` and combinations thereof -> a list of ports."""
    ports: list[int] = []
    for chunk in spec.replace(" ", "").split(","):
        if not chunk:
            continue
        if "-" in chunk[1:]:  # not a leading minus
            low, _, high = chunk.partition("-")
            start, end = int(low), int(high)
            if end < start:
                raise SystemExit(f"bad port range '{chunk}': {end} is below {start}")
            ports.extend(range(start, end + 1))
        else:
            ports.append(int(chunk))
    if not ports:
        raise SystemExit(f"no ports parsed from '{spec}'")
    return ports


def ports_from_env(plural_var: str, singular_var: str, default: str) -> list[int]:
    """The configured endpoints, preferring the plural variable when it is set."""
    spec = os.environ.get(plural_var, "").strip()
    if spec:
        return parse_ports(spec)
    return parse_ports(os.environ.get(singular_var, default).strip() or default)


def pick(ports: list[int]) -> int:
    """This thread's endpoint. One port means every thread gets the same one."""
    return ports[slot() % len(ports)]


def describe(ports: list[int]) -> str:
    if len(ports) == 1:
        return str(ports[0])
    contiguous = ports == list(range(ports[0], ports[-1] + 1))
    if contiguous:
        return f"{len(ports)} instances on {ports[0]}-{ports[-1]}"
    return f"{len(ports)} instances on {','.join(map(str, ports))}"
