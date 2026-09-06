"""Instance sharding: parsing, thread pinning, and the single-port identity.

The identity is the important one.  Sharding is the only change in this stage that
degrades *silently* -- with `PROCARENA_PG_PORTS` unset, or unreadable, everything still
works and simply lands on one server -- so the test that matters is that the unset case
is byte-for-byte what it was before there was any such thing as a port list.
"""

from __future__ import annotations

from concurrent.futures import ThreadPoolExecutor

import pytest

from procarena.common.db import endpoints


def test_parse_ports_accepts_the_three_written_forms():
    assert endpoints.parse_ports("5432") == [5432]
    assert endpoints.parse_ports("5432,5433,5435") == [5432, 5433, 5435]
    assert endpoints.parse_ports("5432-5434") == [5432, 5433, 5434]
    assert endpoints.parse_ports("5432, 5435-5437") == [5432, 5435, 5436, 5437]


def test_parse_ports_rejects_nonsense_loudly():
    with pytest.raises(SystemExit):
        endpoints.parse_ports("")
    with pytest.raises(SystemExit):
        endpoints.parse_ports("5434-5432")


def test_ports_from_env_prefers_the_plural_and_falls_back(monkeypatch):
    monkeypatch.setenv("T_PORTS", "1,2,3")
    monkeypatch.setenv("T_PORT", "9")
    assert endpoints.ports_from_env("T_PORTS", "T_PORT", "7") == [1, 2, 3]

    monkeypatch.setenv("T_PORTS", "")
    assert endpoints.ports_from_env("T_PORTS", "T_PORT", "7") == [9]

    monkeypatch.delenv("T_PORT")
    assert endpoints.ports_from_env("T_PORTS", "T_PORT", "7") == [7]


def test_a_thread_keeps_one_endpoint_for_its_whole_life():
    """The reason the slot is thread-local: a scratch schema lives on one server."""
    ports = [5432, 5433, 5435, 5436]

    def seen(_):
        return {endpoints.pick(ports) for _ in range(20)}

    with ThreadPoolExecutor(max_workers=4) as pool:
        assert all(len(item) == 1 for item in pool.map(seen, range(8)))


def test_one_port_is_the_identity():
    with ThreadPoolExecutor(max_workers=8) as pool:
        assert set(pool.map(lambda _: endpoints.pick([5432]), range(32))) == {5432}


def test_postgres_config_is_unchanged_when_only_the_singular_var_is_set(monkeypatch):
    from procarena.common.db import postgres

    monkeypatch.setenv("PROCARENA_PG_PORTS", "")
    monkeypatch.setenv("PROCARENA_PG_PORT", "5599")
    with ThreadPoolExecutor(max_workers=6) as pool:
        assert set(pool.map(lambda _: postgres.config()["port"], range(24))) == {5599}


def test_postgres_config_spreads_when_the_plural_var_is_set(monkeypatch):
    from procarena.common.db import postgres

    monkeypatch.setenv("PROCARENA_PG_PORTS", "6000-6003")
    assert postgres.ports() == [6000, 6001, 6002, 6003]
    assert postgres.config()["port"] in {6000, 6001, 6002, 6003}


def test_describe_reads_as_prose():
    assert endpoints.describe([5432]) == "5432"
    assert endpoints.describe([5432, 5433, 5434]) == "3 instances on 5432-5434"
    assert endpoints.describe([5432, 5440]) == "2 instances on 5432,5440"


def test_scratch_schema_is_unique_across_processes():
    """Two `single build` processes on one instance must not pick the same schema name.

    They can: `threading.get_ident()` is only unique inside one interpreter, and the
    schema is created in a transaction that never commits, so a collision blocks until
    `statement_timeout` and is then misread as a procedure that failed to create.
    """
    import os
    from procarena.common.db import postgres

    name = postgres._scratch()
    assert str(os.getpid()) in name
    assert name.startswith("plb_")
