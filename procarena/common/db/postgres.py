"""Running PL/pgSQL against the live PostgreSQL container.

"Freshly restored database", in design 5 and 6, is implemented here as a transaction that
is rolled back unconditionally.  Nothing is ever committed, so the corpus databases come
out byte-for-byte as they went in and no dump has to be reloaded between attempts -- a
whole call-suite attempt costs well under a second instead of a restore.  The procedures
are created in a per-thread scratch schema rather than `public`, so two workers on the
same database cannot collide on `sp`'s key in pg_proc.

Within a trace, each call gets a SAVEPOINT.  A call that raises is rolled back to it, so a
failed call cannot poison the calls after it, and the cumulative state stays exactly the
state produced by the calls that did succeed.
"""

from __future__ import annotations

import math
import os
import threading
import time
import uuid
from collections import OrderedDict

import psycopg

from . import endpoints
from .base import (CallOutcome, Measure, Observation, TableRows, Trace, state_hash,
                   table_hashes)

# Connections are cached per thread AND per database; an unbounded cache is a slow-motion
# outage, since a run walking 60 databases on 16 workers would hold far more connections
# than PostgreSQL's default max_connections of 100. One task only ever touches one
# database, so a tiny LRU keeps the reuse at a bounded cost.
MAX_CONNECTIONS_PER_THREAD = int(os.environ.get("PROCARENA_PG_MAX_CONNS_PER_THREAD", "2"))

_local = threading.local()


def _scratch() -> str:
    """This worker's private schema name, unique across threads *and processes*.

    The pid is not decoration.  `threading.get_ident()` is only unique within one
    interpreter, so two `single build` processes on one instance could pick the same name,
    and since the schema is created inside a transaction that is never committed, the
    second one blocks on the first until `statement_timeout` fires -- 30 seconds later
    `trace` reads that as a procedure that failed to create and drops a sound record.
    Running several experiments at once is exactly what triggers it.
    """
    return f"plb_{os.getpid()}_{threading.get_ident()}"


def ports() -> list[int]:
    """Every instance this process may use, in order."""
    return endpoints.ports_from_env("PROCARENA_PG_PORTS", "PROCARENA_PG_PORT", "5532")


def config() -> dict:
    """Connection settings for *this thread*.

    `port` is the calling thread's endpoint, which is the whole of the sharding: a thread
    keeps one instance for its life (endpoints.slot), so a scratch schema it created is
    always on the server it later looks for it on.  With a single port configured -- the
    default, and what PROCARENA_PG_PORT alone gives -- every thread gets the same one and
    this is byte-for-byte the previous behaviour.
    """
    return {
        "host": os.environ.get("PROCARENA_PG_HOST", "127.0.0.1"),
        "port": endpoints.pick(ports()),
        "user": os.environ.get("PROCARENA_PG_USER", "postgres"),
        "password": os.environ.get("PROCARENA_PG_PASSWORD", ""),
    }


def timing_port() -> int:
    """Where B2's measured runs go: a dedicated instance when one is configured.

    Timing is the one thing in this backend that a neighbour can disturb, so
    PROCARENA_PG_TIMING_PORT lets measured runs use an instance that carries no build or
    episode traffic.  It must hold the same databases; default is the primary port.
    """
    raw = os.environ.get("PROCARENA_PG_TIMING_PORT", "").strip()
    return int(raw) if raw else config()["port"]


def _connection(database: str, port: int | None = None):
    cache = getattr(_local, "connections", None)
    if cache is None:
        cache = _local.connections = OrderedDict()
    settings = config()
    key = (database, port or settings["port"])
    if key in cache:
        cache.move_to_end(key)
        return cache[key]

    while len(cache) >= MAX_CONNECTIONS_PER_THREAD:
        _, evicted = cache.popitem(last=False)
        try:
            evicted.close()
        except psycopg.Error:
            pass

    cache[key] = psycopg.connect(
        host=settings["host"], port=key[1], user=settings["user"],
        password=settings["password"], dbname=database, connect_timeout=10,
    )
    return cache[key]


def close() -> None:
    for connection in getattr(_local, "connections", {}).values():
        try:
            connection.close()
        except psycopg.Error:
            pass
    _local.connections = OrderedDict()


def _error(exc: Exception) -> str:
    if isinstance(exc, psycopg.Error) and exc.diag is not None:
        state = exc.diag.sqlstate or ""
        message = (exc.diag.message_primary or str(exc)).strip()
        detail = (exc.diag.message_detail or "").strip()
        return f"[{state}] {message}" + (f" -- {detail}" if detail else "")
    return f"{type(exc).__name__}: {exc}"


def _user_tables(cursor) -> list[str]:
    cursor.execute(
        "SELECT tablename FROM pg_catalog.pg_tables "
        "WHERE schemaname = 'public' ORDER BY tablename"
    )
    return [row[0] for row in cursor.fetchall()]


def _read(cursor, tables: list[str]) -> list[tuple[str, list | None]]:
    rows = []
    for table in tables:
        # A savepoint per table: one unreadable table must not abort the whole snapshot.
        cursor.execute("SAVEPOINT snap")
        try:
            cursor.execute(f'SELECT * FROM public."{table}"')
            rows.append((table, cursor.fetchall()))
            cursor.execute("RELEASE SAVEPOINT snap")
        except psycopg.Error:
            cursor.execute("ROLLBACK TO SAVEPOINT snap")
            rows.append((table, None))
    return rows


def _snapshot(cursor, tables: list[str]) -> tuple[str, dict]:
    rows = _read(cursor, tables)
    return state_hash(rows), table_hashes(rows)


def _rows_with_columns(cursor, tables: list[str]) -> dict:
    out = {}
    for table in tables:
        cursor.execute("SAVEPOINT snap")
        try:
            cursor.execute(f'SELECT * FROM public."{table}"')
            fetched = cursor.fetchall()
            columns = [column.name for column in (cursor.description or [])]
            cursor.execute("RELEASE SAVEPOINT snap")
            out[table] = TableRows(columns, [tuple(row) for row in fetched])
        except psycopg.Error:
            cursor.execute("ROLLBACK TO SAVEPOINT snap")
            out[table] = TableRows([], [])
    return out


def trace(database: str, preamble: list[str], procedure: str, calls: list[str],
          *, statement_timeout_ms: int = 30000) -> Trace:
    """Create the procedures, run the calls in sequence, report the state after each."""
    connection = _connection(database)
    scratch = _scratch()
    result = Trace()
    try:
        with connection.cursor() as cursor:
            cursor.execute(f"SET LOCAL statement_timeout = {int(statement_timeout_ms)}")
            cursor.execute(f'CREATE SCHEMA IF NOT EXISTS "{scratch}"')
            # sp resolves to the scratch copy; the tables it touches stay in public.
            cursor.execute(f'SET LOCAL search_path = "{scratch}", public')

            tables = _user_tables(cursor)
            for source in [*preamble, procedure]:
                try:
                    cursor.execute(source)
                except psycopg.Error as exc:
                    result.create_error = _error(exc)
                    return result

            previous, previous_tables = _snapshot(cursor, tables)
            result.initial_state, result.initial_tables = previous, previous_tables
            for index, call in enumerate(calls):
                cursor.execute("SAVEPOINT call")
                try:
                    cursor.execute(call)
                    cursor.execute("RELEASE SAVEPOINT call")
                    state, per_table = _snapshot(cursor, tables)
                    result.outcomes.append(
                        CallOutcome(index, call, True, "", state, state != previous,
                                    per_table))
                    previous, previous_tables = state, per_table
                except psycopg.Error as exc:
                    cursor.execute("ROLLBACK TO SAVEPOINT call")
                    result.outcomes.append(
                        CallOutcome(index, call, False, _error(exc), previous, False,
                                    previous_tables))
            return result
    finally:
        connection.rollback()  # never commit: the corpus databases stay pristine


def observe(database: str, preamble: list[str], procedure: str, call: str,
            *, tables: list[str] | None = None,
            statement_timeout_ms: int = 30000) -> Observation:
    """Run one call from a fresh start and report the rows on both sides of it.

    Same isolation as `trace` -- one transaction, rolled back -- so an example is read
    against the pristine database exactly as the solver will read it.
    """
    connection = _connection(database)
    scratch = _scratch()
    result = Observation()
    try:
        with connection.cursor() as cursor:
            cursor.execute(f"SET LOCAL statement_timeout = {int(statement_timeout_ms)}")
            cursor.execute(f'CREATE SCHEMA IF NOT EXISTS "{scratch}"')
            cursor.execute(f'SET LOCAL search_path = "{scratch}", public')

            available = _user_tables(cursor)
            wanted = [table for table in (tables or available) if table in available]
            for source in [*preamble, procedure]:
                try:
                    cursor.execute(source)
                except psycopg.Error as exc:
                    result.create_error = _error(exc)
                    return result

            result.before = _rows_with_columns(cursor, wanted)
            cursor.execute("SAVEPOINT call")
            try:
                cursor.execute(call)
                cursor.execute("RELEASE SAVEPOINT call")
                result.ok = True
                result.after = _rows_with_columns(cursor, wanted)
            except psycopg.Error as exc:
                cursor.execute("ROLLBACK TO SAVEPOINT call")
                result.error = _error(exc)
                result.after = dict(result.before)
            return result
    finally:
        connection.rollback()


def preflight(database: str) -> None:
    """Fail once, loudly, rather than once per worker inside the pool."""
    settings = config()
    try:
        _connection(database).rollback()
    except psycopg.Error as exc:
        raise SystemExit(
            f"cannot reach PostgreSQL at {settings['user']}@{settings['host']}:"
            f"{settings['port']}/{database}\n  {str(exc).strip()}\n\n"
            "Credentials come from PROCARENA_PG_* in .env; start the container with "
            "scripts/start_databases.sh."
        ) from exc


# --- the episode session ------------------------------------------------------------
#
# `trace` and `observe` each open a transaction, do one thing and roll back.  An episode
# does the same thing spread over minutes: the solver compiles, runs SQL, looks at rows,
# and everything it does must vanish when the episode ends.  That is the same mechanism
# held open rather than a new one -- one transaction, never committed, a private scratch
# schema first on the search path, and `ROLLBACK` as the reset button.
#
# The connection is this session's own rather than the thread-local cache's: the cache
# exists to let short traces reuse a connection, and a session that holds a transaction
# open for the length of an episode must not be handed to the next caller.

MAX_RESULT_ROWS = 50
MAX_CELL_CHARS = 200


class Session:
    """One episode's private view of a corpus database."""

    def __init__(self, database: str, preamble: list[str], *,
                 statement_timeout_ms: int = 30000) -> None:
        self.database = database
        self.preamble = list(preamble or [])
        self.statement_timeout_ms = int(statement_timeout_ms)
        self.schema = f"plb_ep_{uuid.uuid4().hex[:12]}"
        settings = config()
        self._connection = psycopg.connect(
            host=settings["host"], port=settings["port"], user=settings["user"],
            password=settings["password"], dbname=database, connect_timeout=10,
        )
        self._begin()

    # --- lifecycle ------------------------------------------------------------
    def _begin(self) -> None:
        with self._connection.cursor() as cursor:
            cursor.execute(f"SET LOCAL statement_timeout = {self.statement_timeout_ms}")
            cursor.execute(f'CREATE SCHEMA IF NOT EXISTS "{self.schema}"')
            cursor.execute(f'SET LOCAL search_path = "{self.schema}", public')
            for source in self.preamble:
                cursor.execute(source)

    def reset(self) -> None:
        """Back to pristine. Everything the solver did was in one transaction."""
        self._connection.rollback()
        self._begin()

    def close(self) -> None:
        try:
            self._connection.rollback()
        except psycopg.Error:
            pass
        try:
            self._connection.close()
        except psycopg.Error:
            pass

    # --- the three things a solver can do -------------------------------------
    def execute(self, sql: str) -> dict:
        """Run one statement. Rows if it returned any, a row count if it did not."""
        with self._connection.cursor() as cursor:
            cursor.execute("SAVEPOINT step")
            try:
                cursor.execute(sql)
            except psycopg.Error as exc:
                cursor.execute("ROLLBACK TO SAVEPOINT step")
                return {"ok": False, "error": _error(exc)}
            if cursor.description is None:
                count = cursor.rowcount
                cursor.execute("RELEASE SAVEPOINT step")
                return {"ok": True, "rowcount": count}
            columns = [column.name for column in cursor.description]
            fetched = cursor.fetchmany(MAX_RESULT_ROWS + 1)
            cursor.execute("RELEASE SAVEPOINT step")
            return _rows_payload(columns, fetched)

    def compile(self, code: str) -> dict:
        """Create the procedure and immediately undo it.

        Rolling back to the savepoint unconditionally is what makes this a compile rather
        than a smuggled `execute`: nothing the source did survives the call, and a
        subsequent `CALL` cannot see a procedure that was compiled this way.
        """
        with self._connection.cursor() as cursor:
            cursor.execute("SAVEPOINT compile")
            try:
                cursor.execute(code)
                return {"ok": True, "error": ""}
            except psycopg.Error as exc:
                return {"ok": False, "error": _error(exc)}
            finally:
                cursor.execute("ROLLBACK TO SAVEPOINT compile")

    def sample(self, table: str, limit: int) -> dict:
        """Rows from one table, in a stable order so a repeat call is a repeat answer."""
        available = self.tables()
        match = next((name for name in available if name.lower() == table.lower()), None)
        if match is None:
            return {"ok": False,
                    "error": f"no such table: {table!r}. Tables: "
                             f"{', '.join(sorted(available))}"}
        order = self._order_by(match)
        with self._connection.cursor() as cursor:
            cursor.execute("SAVEPOINT sample")
            try:
                cursor.execute(f'SELECT * FROM "{match}"{order} LIMIT {int(limit)}')
                columns = [column.name for column in (cursor.description or [])]
                fetched = cursor.fetchall()
                cursor.execute("RELEASE SAVEPOINT sample")
            except psycopg.Error as exc:
                cursor.execute("ROLLBACK TO SAVEPOINT sample")
                return {"ok": False, "error": _error(exc)}
        return _rows_payload(columns, fetched)

    # --- introspection --------------------------------------------------------
    def tables(self) -> list[str]:
        with self._connection.cursor() as cursor:
            cursor.execute(
                "SELECT table_name FROM information_schema.tables "
                "WHERE table_schema = ANY(%s) AND table_type = 'BASE TABLE'",
                ([self.schema, "public"],))
            return [row[0] for row in cursor.fetchall()]

    def _order_by(self, table: str) -> str:
        with self._connection.cursor() as cursor:
            cursor.execute(
                "SELECT a.attname FROM pg_index i "
                "JOIN pg_attribute a ON a.attrelid = i.indrelid "
                "                   AND a.attnum = ANY(i.indkey) "
                "WHERE i.indrelid = %s::regclass AND i.indisprimary "
                "ORDER BY array_position(i.indkey, a.attnum)", (f'"{table}"',))
            keys = [row[0] for row in cursor.fetchall()]
        if not keys:
            return ""
        return " ORDER BY " + ", ".join(f'"{key}"' for key in keys)


def _rows_payload(columns: list[str], fetched: list) -> dict:
    truncated = len(fetched) > MAX_RESULT_ROWS
    rows = []
    for row in fetched[:MAX_RESULT_ROWS]:
        rows.append([_cell(value) for value in row])
    return {"ok": True, "columns": columns, "rows": rows, "truncated": truncated}


def _cell(value) -> str:
    text = "NULL" if value is None else str(value)
    return text if len(text) <= MAX_CELL_CHARS else text[:MAX_CELL_CHARS] + "..."


def session(database: str, preamble: list[str], *,
            statement_timeout_ms: int = 30000) -> Session:
    return Session(database, preamble, statement_timeout_ms=statement_timeout_ms)


# --- B2: scaled copies and measured runs ---------------------------------------------
#
# EX never looks at the clock.  B2's criterion does, and the corpus databases are far too
# small for a row-by-row rewrite to take measurably longer than a set-based one on them --
# so a measured run first *scales* the tables, inside the same rolled-back transaction, and
# then times the calls.  Scaling keeps every key legal: an integer key column is shifted
# downwards by a stride per copy (negative, so a procedure's own `nextval` inserts cannot
# collide with a copy), a text key gains a `#g` suffix, and a foreign-key column follows
# the formula of the column it references.  A table whose keys cannot be remapped, or whose
# copies a constraint rejects, is simply left at its original size and reported as such.
#
# Work is read from `pg_stat_xact_user_tables`, which counts the current transaction's
# scans, tuples and writes as they happen.  The counters are read *before* the state
# snapshot so the snapshot's own reads do not show up as the procedure's work.

WORK_MEASURE = "scans"
MAX_MULTIPLIER = 10000

_WORK = ("SELECT coalesce(sum(seq_scan + idx_scan), 0), "
         "coalesce(sum(seq_tup_read + idx_tup_fetch), 0), "
         "coalesce(sum(n_tup_ins + n_tup_upd + n_tup_del), 0) "
         "FROM pg_stat_xact_user_tables WHERE schemaname = 'public'")
_NUMERIC = {"smallint", "integer", "bigint", "numeric", "real", "double precision"}
_TEXTUAL = {"text", "character varying", "character"}


def _work(cursor) -> dict:
    cursor.execute(_WORK)
    scans, tuples, writes = cursor.fetchone()
    return {"scans": int(scans), "tuples": int(tuples), "writes": int(writes)}


def _delta(after: dict, before: dict) -> dict:
    return {key: after[key] - before[key] for key in after}


def _columns(cursor, table: str) -> list[dict]:
    cursor.execute(
        "SELECT a.attnum, a.attname, format_type(a.atttypid, a.atttypmod), "
        "       a.attidentity, a.attgenerated "
        "FROM pg_attribute a JOIN pg_class c ON c.oid = a.attrelid "
        "JOIN pg_namespace n ON n.oid = c.relnamespace "
        "WHERE n.nspname = 'public' AND c.relname = %s AND a.attnum > 0 "
        "      AND NOT a.attisdropped ORDER BY a.attnum", (table,))
    return [{"attnum": attnum, "name": name, "type": typ.split("(")[0].strip(),
             "identity": identity or "", "generated": generated or ""}
            for attnum, name, typ, identity, generated in cursor.fetchall()]


def _keys(cursor, columns: dict) -> tuple[dict, dict]:
    """PK/UNIQUE columns per table, and (table, column) -> (referenced table, column)."""
    cursor.execute(
        "SELECT r.relname, c.contype, c.conkey, c.confkey, f.relname "
        "FROM pg_constraint c JOIN pg_class r ON r.oid = c.conrelid "
        "JOIN pg_namespace n ON n.oid = r.relnamespace "
        "LEFT JOIN pg_class f ON f.oid = c.confrelid "
        "WHERE n.nspname = 'public' AND c.contype IN ('p', 'u', 'f')")
    names = {table: {col["attnum"]: col["name"] for col in cols}
             for table, cols in columns.items()}
    keys: dict = {table: set() for table in columns}
    references: dict = {}
    for table, contype, conkey, confkey, referenced in cursor.fetchall():
        if table not in names:
            continue
        if contype in ("p", "u"):
            keys[table].update(names[table][num] for num in conkey if num in names[table])
        elif referenced in names:
            for own, other in zip(conkey, confkey or []):
                if own in names[table] and other in names[referenced]:
                    references[(table, names[table][own])] = (referenced,
                                                             names[referenced][other])
    return keys, references


def _stride(cursor, table: str, column: str) -> int:
    cursor.execute(f'SELECT max("{column}") - min("{column}") + 1 FROM public."{table}"')
    value = cursor.fetchone()[0]
    return max(1, int(value)) if value is not None else 1


def _ordered(tables: list[str], references: dict) -> list[str]:
    """Parents before children, so a child's copies find the parent rows they reference."""
    parents = {table: set() for table in tables}
    for (table, _), (referenced, _) in references.items():
        if referenced != table and referenced in parents:
            parents[table].add(referenced)
    out, pending = [], list(tables)
    while pending:
        ready = [t for t in pending if parents[t] <= set(out)]
        if not ready:                      # a cycle: take them in name order
            ready = [pending[0]]
        out += ready
        pending = [t for t in pending if t not in ready]
    return out


def scale_tables(cursor, tables: list[str], target_rows: int) -> dict:
    """Multiply every table's rows up to about `target_rows`, keeping every key legal.

    Returns the multiplier actually applied per table (1 where nothing could be done).
    Runs inside the caller's transaction and is undone by the caller's rollback.
    """
    columns = {table: _columns(cursor, table) for table in tables}
    keys, references = _keys(cursor, columns)
    counts = {}
    for table in tables:
        cursor.execute(f'SELECT count(*) FROM public."{table}"')
        counts[table] = int(cursor.fetchone()[0])

    strides: dict = {}
    applied: dict = {}
    for table in _ordered(tables, references):
        rows = counts[table]
        wanted = min(MAX_MULTIPLIER, math.ceil(target_rows / rows)) if rows else 1
        key_columns = keys[table]
        # A junction table -- every key column is a foreign key -- cannot outgrow its
        # parents without reusing a combination, so it takes the smallest parent multiplier.
        if key_columns and all((table, col) in references for col in key_columns):
            for col in key_columns:
                parent = references[(table, col)][0]
                wanted = min(wanted, applied.get(parent, wanted if parent == table else 1))
        if wanted <= 1 or rows == 0:
            applied[table] = 1
            continue

        names, exprs, supported = [], [], True
        for col in columns[table]:
            if col["generated"]:
                continue
            name, kind = col["name"], col["type"]
            quoted = f's."{name}"'
            reference = references.get((table, name))
            if reference is not None and (reference[0] == table
                                          or applied.get(reference[0], 1) > 1):
                parent, parent_col = reference
                copies = wanted if parent == table else applied[parent]
                g = f"(g % {copies})"
                if kind in _NUMERIC:
                    strides.setdefault((parent, parent_col),
                                       _stride(cursor, parent, parent_col))
                    expr = f"({quoted} - {g} * {strides[(parent, parent_col)]})"
                elif kind in _TEXTUAL:
                    expr = (f"(CASE WHEN {g} = 0 THEN {quoted} "
                            f"ELSE {quoted} || '#' || {g} END)")
                else:
                    supported = False
                    break
            elif name in key_columns:
                if kind in _NUMERIC:
                    strides.setdefault((table, name), _stride(cursor, table, name))
                    expr = f"({quoted} - g * {strides[(table, name)]})"
                elif kind in _TEXTUAL:
                    expr = f"({quoted} || '#' || g)"
                else:
                    supported = False
                    break
            else:
                expr = quoted
            names.append(f'"{name}"')
            exprs.append(expr)
        if not supported or not names:
            applied[table] = 1
            continue

        override = (" OVERRIDING SYSTEM VALUE"
                    if any(col["identity"] == "a" for col in columns[table]) else "")
        statement = (f'INSERT INTO public."{table}" ({", ".join(names)}){override} '
                     f'SELECT {", ".join(exprs)} FROM public."{table}" s, '
                     f"generate_series(1, {wanted - 1}) g")
        cursor.execute("SAVEPOINT scale")
        try:
            cursor.execute(statement)
            cursor.execute("RELEASE SAVEPOINT scale")
            applied[table] = wanted
        except psycopg.Error:
            cursor.execute("ROLLBACK TO SAVEPOINT scale")
            applied[table] = 1
    return applied


def measure(database: str, preamble: list[str], procedure: str, calls: list[str],
            *, scale_rows: int = 0, statement_timeout_ms: int = 30000) -> Measure:
    """Create the procedures, scale the data, run the calls, and account for each one.

    Same isolation as `trace`: one transaction, rolled back whatever happens.  The clock is
    the client's, around `execute` alone; the round trip to a local container is a fraction
    of a millisecond and every role pays it alike.
    """
    connection = _connection(database, timing_port())
    scratch = _scratch()
    result = Measure()
    try:
        with connection.cursor() as cursor:
            cursor.execute(f"SET LOCAL statement_timeout = {int(statement_timeout_ms)}")
            cursor.execute(f'CREATE SCHEMA IF NOT EXISTS "{scratch}"')
            cursor.execute(f'SET LOCAL search_path = "{scratch}", public')

            tables = _user_tables(cursor)
            for source in [*preamble, procedure]:
                try:
                    cursor.execute(source)
                except psycopg.Error as exc:
                    result.create_error = _error(exc)
                    return result
            if scale_rows:
                result.scaled = scale_tables(cursor, tables, scale_rows)

            result.ok = True
            totals = {"scans": 0, "tuples": 0, "writes": 0}
            for call in calls:
                before = _work(cursor)
                cursor.execute("SAVEPOINT call")
                started = time.perf_counter()
                try:
                    cursor.execute(call)
                    elapsed = time.perf_counter() - started
                    cursor.execute("RELEASE SAVEPOINT call")
                except psycopg.Error as exc:
                    cursor.execute("ROLLBACK TO SAVEPOINT call")
                    result.ok = False
                    result.error = _error(exc)
                    result.per_call.append({"ok": False, "seconds": 0.0, "work": {}})
                    break
                delta = _delta(_work(cursor), before)
                for key in totals:
                    totals[key] += delta[key]
                result.seconds += elapsed
                result.per_call.append({"ok": True, "seconds": round(elapsed, 6),
                                        "work": delta})
            result.work = totals
            result.final_state = state_hash(_read(cursor, tables))
            return result
    finally:
        connection.rollback()
