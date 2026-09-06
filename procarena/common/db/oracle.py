"""Running PL/SQL against the live Oracle XE container.

Oracle cannot borrow the PostgreSQL trick.  CREATE PROCEDURE issues an implicit COMMIT,
so a trace cannot be undone by rolling back; isolation has to come from running against a
*copy*.  Each worker therefore owns a private schema `<DB>_BTW<run><n>` which is rebuilt
from the canonical schema at the start of every trace.

The rebuild is pure SQL -- `CREATE TABLE ... AS SELECT` per table, then the NOT NULL,
primary-key and unique constraints read back out of ALL_CONSTRAINTS.  Deliberately not
the dump files: the legacy dump importer was removed in the reset commit (design 11,
item 3), and a procedure only needs the tables, their data and the constraints that decide
whether a write is legal.  Foreign keys and indexes are not reproduced; they change
performance and referential errors, neither of which the state hash observes.

A second Oracle wrinkle: CREATE PROCEDURE with a compile error does *not* raise.  The
object is created INVALID and the statement reports success, so ALL_ERRORS is read after
every create and any row is treated as a create failure.

STATUS: implemented to the same contract as the PostgreSQL backend but **not yet validated
end to end** -- the first production run covered PostgreSQL only.  Run
`python -m procarena.cli check-db --dialect oracle` before trusting an Oracle build.
"""

from __future__ import annotations

import itertools
import math
import os
import re
import threading
import time

import oracledb

from .base import (CallOutcome, Measure, Observation, TableRows, Trace, state_hash,
                   table_hashes)

# Worker numbers repeat in every process; a short pid token keeps two simultaneous runs
# from rebuilding and dropping each other's schemas.
_RUN_TOKEN = format(os.getpid(), "X")[-4:]
WORKER_SUFFIX = f"_BTW{_RUN_TOKEN}_"

MAX_IDENTIFIER = 30
# An episode's private schema: `<DB>_EP<hex>`, distinct from the worker copies so that
# neither cleanup can take the other's.
EPISODE_SUFFIX = "_EP"

# python-oracledb thin mode does its login handshake inside the `cryptography` C
# extension, and many threads connecting at the same instant can race there hard enough
# to take the interpreter down. Connecting is sub-second, so serialising just the connect
# costs nothing and removes the race.
_CONNECT_LOCK = threading.Lock()
_local = threading.local()
_worker_ids: dict[int, int] = {}
_worker_lock = threading.Lock()
_worker_counter = itertools.count()


def config() -> dict:
    return {
        "host": os.environ.get("PROCARENA_ORACLE_HOST", "127.0.0.1"),
        "port": int(os.environ.get("PROCARENA_ORACLE_PORT", "1621")),
        "user": os.environ.get("PROCARENA_ORACLE_USER", "system"),
        "password": os.environ.get("PROCARENA_ORACLE_PASSWORD", ""),
        "service": os.environ.get("PROCARENA_ORACLE_SERVICE", "XEPDB1"),
    }


def _worker_suffix() -> str:
    thread = threading.get_ident()
    with _worker_lock:
        if thread not in _worker_ids:
            _worker_ids[thread] = next(_worker_counter)
    return f"{WORKER_SUFFIX}{_worker_ids[thread]}"


def _physical(database: str) -> str:
    """A bounded schema name that never truncates the isolation suffix."""
    logical = re.sub(r"[^A-Za-z0-9_]", "_", database).upper()
    suffix = _worker_suffix()
    return f"{logical[:MAX_IDENTIFIER - len(suffix)]}{suffix}"


def _connection():
    connection = getattr(_local, "connection", None)
    if connection is not None:
        try:
            connection.ping()
            return connection
        except Exception:  # noqa: BLE001 - the thin transport can raise AttributeError
            try:
                connection.close()
            except Exception:  # noqa: BLE001 - already unusable
                pass
            _local.connection = None
    settings = config()
    dsn = f"{settings['host']}:{settings['port']}/{settings['service']}"
    with _CONNECT_LOCK:
        connection = _local.connection = oracledb.connect(
            user=settings["user"], password=settings["password"], dsn=dsn)
    return connection


# --- rebuilding a private copy --------------------------------------------------------

def _exists(cursor, schema: str) -> bool:
    cursor.execute("SELECT 1 FROM all_users WHERE username = :name", name=schema)
    return cursor.fetchone() is not None


def _drop(cursor, schema: str) -> None:
    if _exists(cursor, schema):
        cursor.execute(f'DROP USER "{schema}" CASCADE')


def _tables(cursor, schema: str) -> list[str]:
    cursor.execute(
        "SELECT table_name FROM all_tables WHERE owner = :owner ORDER BY table_name",
        owner=schema)
    return [row[0] for row in cursor.fetchall()]


def _copy_constraints(cursor, source: str, target: str, table: str) -> None:
    """Reproduce NOT NULL, PRIMARY KEY and UNIQUE -- the constraints a write can violate."""
    cursor.execute(
        "SELECT c.constraint_type, c.constraint_name, c.search_condition_vc "
        "FROM all_constraints c "
        "WHERE c.owner = :owner AND c.table_name = :tab AND c.constraint_type IN ('C','P','U')",
        owner=source, tab=table)
    constraints = cursor.fetchall()
    for kind, name, condition in constraints:
        if kind == "C":
            # Only NOT NULL is reproduced; a general CHECK may reference objects the copy
            # does not have, and failing the rebuild over one is worse than skipping it.
            if not condition or not re.fullmatch(
                    r'\s*"?[\w$#]+"?\s+IS\s+NOT\s+NULL\s*', str(condition), re.I):
                continue
            try:
                cursor.execute(f'ALTER TABLE "{target}"."{table}" ADD CHECK ({condition})')
            except oracledb.Error:
                pass
            continue
        cursor.execute(
            "SELECT column_name FROM all_cons_columns "
            "WHERE owner = :owner AND constraint_name = :name ORDER BY position",
            owner=source, name=name)
        columns = ", ".join(f'"{row[0]}"' for row in cursor.fetchall())
        if not columns:
            continue
        keyword = "PRIMARY KEY" if kind == "P" else "UNIQUE"
        try:
            cursor.execute(
                f'ALTER TABLE "{target}"."{table}" ADD {keyword} ({columns})')
        except oracledb.Error:
            pass


def rebuild(database: str, target: str | None = None, connection=None) -> str:
    """Drop and recreate a private copy of `database` -- this worker's, unless a name is
    given (the episode session owns one of its own). Returns its name."""
    source = re.sub(r"[^A-Za-z0-9_]", "_", database).upper()
    target = target or _physical(database)
    connection = connection or _connection()
    with connection.cursor() as cursor:
        if not _exists(cursor, source):
            raise RuntimeError(f"Oracle schema {source} is not loaded on this instance")
        _drop(cursor, target)
        password = f"{target.lower()}_pwd"[:MAX_IDENTIFIER]
        cursor.execute(f'CREATE USER "{target}" IDENTIFIED BY "{password}"')
        cursor.execute(f'GRANT CONNECT, RESOURCE, UNLIMITED TABLESPACE TO "{target}"')
        for table in _tables(cursor, source):
            cursor.execute(
                f'CREATE TABLE "{target}"."{table}" AS SELECT * FROM "{source}"."{table}"')
            _copy_constraints(cursor, source, target, table)
        connection.commit()
    return target


def drop_worker_schemas() -> int:
    """Remove every private copy this process created. Called once at the end of a run."""
    dropped = 0
    try:
        connection = _connection()
        with connection.cursor() as cursor:
            cursor.execute("SELECT username FROM all_users WHERE username LIKE :pattern "
                           "OR username LIKE :episodes",
                           pattern=f"%{WORKER_SUFFIX}%", episodes=f"%{EPISODE_SUFFIX}%")
            for (name,) in cursor.fetchall():
                try:
                    cursor.execute(f'DROP USER "{name}" CASCADE')
                    dropped += 1
                except oracledb.Error:
                    pass
            connection.commit()
    except Exception:  # noqa: BLE001 - cleanup must never fail a finished run
        pass
    return dropped


def close() -> None:
    connection = getattr(_local, "connection", None)
    if connection is not None:
        try:
            connection.close()
        except oracledb.Error:
            pass
        _local.connection = None


# --- tracing --------------------------------------------------------------------------

_PROC_NAME = re.compile(r"\bPROCEDURE\s+\"?([\w$#]+)\"?", re.IGNORECASE)
_PLSQL_END = re.compile(r"^\s*/\s*$", re.M)


_BLOCK = re.compile(r"^\s*(?:BEGIN|DECLARE)\b", re.IGNORECASE)


def _statement(source: str) -> str:
    """A PL/SQL source ready for execute(): the SQL*Plus `/` terminator removed.

    The trailing semicolon stays: in `CREATE ... END;` it belongs to the PL/SQL, and
    removing it is a syntax error rather than a tidy-up.
    """
    return _PLSQL_END.sub("", source).strip().rstrip("/").strip()


def _call_statement(call: str) -> str:
    """A call ready for execute().

    `CALL sp(1);` is a SQL statement, and the driver rejects the terminating semicolon it
    is always written with.  An anonymous block is PL/SQL, where the final semicolon is
    part of the syntax, so it is left alone.
    """
    text = _statement(call)
    return text if _BLOCK.match(text) else text.rstrip(";").strip()


def _compile_errors(cursor, schema: str, name: str) -> str:
    cursor.execute(
        "SELECT line, position, text FROM all_errors "
        "WHERE owner = :owner AND name = :name ORDER BY sequence",
        owner=schema, name=name.upper())
    rows = cursor.fetchall()
    return "; ".join(f"line {line}:{position} {text.strip()}"
                     for line, position, text in rows)


def _read(cursor, schema: str, tables: list[str]) -> list[tuple[str, list | None]]:
    rows = []
    for table in tables:
        try:
            cursor.execute(f'SELECT * FROM "{schema}"."{table}"')
            rows.append((table, cursor.fetchall()))
        except oracledb.Error:
            rows.append((table, None))
    return rows


def _snapshot(cursor, schema: str, tables: list[str]) -> tuple[str, dict]:
    rows = _read(cursor, schema, tables)
    return state_hash(rows), table_hashes(rows)


def _rows_with_columns(cursor, schema: str, tables: list[str]) -> dict:
    out = {}
    for table in tables:
        try:
            cursor.execute(f'SELECT * FROM "{schema}"."{table}"')
            fetched = cursor.fetchall()
            columns = [column[0] for column in (cursor.description or [])]
            out[table] = TableRows(columns, [tuple(row) for row in fetched])
        except oracledb.Error:
            out[table] = TableRows([], [])
    return out


def trace(database: str, preamble: list[str], procedure: str, calls: list[str],
          *, statement_timeout_ms: int = 30000) -> Trace:
    result = Trace()
    try:
        schema = rebuild(database)
    except Exception as exc:  # noqa: BLE001 - reported as a create failure, not raised
        result.create_error = f"schema rebuild failed: {type(exc).__name__}: {exc}"
        return result

    connection = _connection()
    connection.call_timeout = int(statement_timeout_ms)
    with connection.cursor() as cursor:
        cursor.execute(f'ALTER SESSION SET CURRENT_SCHEMA = "{schema}"')
        tables = _tables(cursor, schema)
        for source in [*preamble, procedure]:
            name = _PROC_NAME.search(source)
            try:
                cursor.execute(_statement(source))
            except oracledb.Error as exc:
                result.create_error = f"{type(exc).__name__}: {exc}"
                return result
            errors = _compile_errors(cursor, schema, name.group(1) if name else "SP")
            if errors:
                result.create_error = errors
                return result

        connection.commit()
        previous, previous_tables = _snapshot(cursor, schema, tables)
        result.initial_state, result.initial_tables = previous, previous_tables
        for index, call in enumerate(calls):
            cursor.execute("SAVEPOINT btcall")
            ok, error = True, ""
            try:
                cursor.execute(_call_statement(call))
            except oracledb.Error as exc:
                ok, error = False, f"{type(exc).__name__}: {exc}"
                try:
                    cursor.execute("ROLLBACK TO SAVEPOINT btcall")
                except oracledb.Error:
                    pass
            if ok:
                state, per_table = _snapshot(cursor, schema, tables)
            else:
                state, per_table = previous, previous_tables
            result.outcomes.append(
                CallOutcome(index, call, ok, error, state, ok and state != previous,
                            per_table))
            previous, previous_tables = state, per_table
    return result


def observe(database: str, preamble: list[str], procedure: str, call: str,
            *, tables: list[str] | None = None,
            statement_timeout_ms: int = 30000) -> Observation:
    """Run one call from a freshly rebuilt schema and report the rows on both sides."""
    result = Observation()
    try:
        schema = rebuild(database)
    except Exception as exc:  # noqa: BLE001 - reported as a create failure, not raised
        result.create_error = f"schema rebuild failed: {type(exc).__name__}: {exc}"
        return result

    connection = _connection()
    connection.call_timeout = int(statement_timeout_ms)
    with connection.cursor() as cursor:
        cursor.execute(f'ALTER SESSION SET CURRENT_SCHEMA = "{schema}"')
        available = _tables(cursor, schema)
        wanted = [table for table in (tables or available) if table in available]
        for source in [*preamble, procedure]:
            name = _PROC_NAME.search(source)
            try:
                cursor.execute(_statement(source))
            except oracledb.Error as exc:
                result.create_error = f"{type(exc).__name__}: {exc}"
                return result
            errors = _compile_errors(cursor, schema, name.group(1) if name else "SP")
            if errors:
                result.create_error = errors
                return result

        connection.commit()
        result.before = _rows_with_columns(cursor, schema, wanted)
        cursor.execute("SAVEPOINT btcall")
        try:
            cursor.execute(_call_statement(call))
            result.ok = True
            result.after = _rows_with_columns(cursor, schema, wanted)
        except oracledb.Error as exc:
            result.error = f"{type(exc).__name__}: {exc}"
            try:
                cursor.execute("ROLLBACK TO SAVEPOINT btcall")
            except oracledb.Error:
                pass
            result.after = dict(result.before)
    return result


def preflight(database: str) -> None:
    settings = config()
    try:
        _connection().ping()
    except Exception as exc:  # noqa: BLE001
        raise SystemExit(
            f"cannot reach Oracle at {settings['user']}@{settings['host']}:"
            f"{settings['port']}/{settings['service']}\n  {exc}\n\n"
            "Credentials come from PROCARENA_ORACLE_* in .env; start the container with "
            "scripts/start_databases.sh."
        ) from exc


# --- the episode session ------------------------------------------------------------
#
# The PostgreSQL session is one held-open transaction.  Oracle cannot borrow it -- CREATE
# PROCEDURE commits -- so the unit of isolation is a private schema of the episode's own,
# built the way `rebuild` builds a worker's copy, and `reset` is a rebuild.  Everything
# the solver does is committed into that schema as it happens and disappears with it.

MAX_RESULT_ROWS = 50
MAX_CELL_CHARS = 200


class Session:
    """One episode's private copy of a corpus database."""

    def __init__(self, database: str, preamble: list[str], *,
                 statement_timeout_ms: int = 30000) -> None:
        import uuid

        self.database = database
        self.preamble = list(preamble or [])
        self.statement_timeout_ms = int(statement_timeout_ms)
        logical = re.sub(r"[^A-Za-z0-9_]", "_", database).upper()
        suffix = f"{EPISODE_SUFFIX}{uuid.uuid4().hex[:8].upper()}"
        self.schema = f"{logical[:MAX_IDENTIFIER - len(suffix)]}{suffix}"
        settings = config()
        dsn = f"{settings['host']}:{settings['port']}/{settings['service']}"
        with _CONNECT_LOCK:
            self._connection = oracledb.connect(
                user=settings["user"], password=settings["password"], dsn=dsn)
        self._connection.call_timeout = self.statement_timeout_ms
        self._begin()

    # --- lifecycle ------------------------------------------------------------
    def _begin(self) -> None:
        rebuild(self.database, self.schema, self._connection)
        with self._connection.cursor() as cursor:
            cursor.execute(f'ALTER SESSION SET CURRENT_SCHEMA = "{self.schema}"')
            for source in self.preamble:
                cursor.execute(_statement(source))
        self._connection.commit()

    def reset(self) -> None:
        """Back to pristine: the schema is rebuilt from the canonical copy."""
        try:
            self._connection.rollback()
        except oracledb.Error:
            pass
        self._begin()

    def close(self) -> None:
        try:
            self._connection.rollback()
            with self._connection.cursor() as cursor:
                cursor.execute('ALTER SESSION SET CURRENT_SCHEMA = "' + config()["user"].upper() + '"')
                _drop(cursor, self.schema)
            self._connection.commit()
        except oracledb.Error:
            pass
        try:
            self._connection.close()
        except oracledb.Error:
            pass

    # --- the three things a solver can do -------------------------------------
    def execute(self, sql: str) -> dict:
        """Run one statement or block. Rows if it returned any, a row count if it did not."""
        text = _solver_statement(sql)
        with self._connection.cursor() as cursor:
            try:
                cursor.execute(text)
            except oracledb.Error as exc:
                try:
                    self._connection.rollback()
                except oracledb.Error:
                    pass
                return {"ok": False, "error": _oracle_error(exc)}
            if cursor.description is None:
                count = cursor.rowcount
                self._connection.commit()
                return {"ok": True, "rowcount": count}
            columns = [column[0] for column in cursor.description]
            fetched = cursor.fetchmany(MAX_RESULT_ROWS + 1)
            self._connection.commit()
            return _rows_payload(columns, fetched)

    def compile(self, code: str) -> dict:
        """Create the procedure, read its errors, and leave the schema as it was.

        CREATE PROCEDURE commits, so "leave nothing behind" is done by hand: a procedure
        of the same name the solver had already created is put back from ALL_SOURCE, and
        one that did not exist before is dropped.
        """
        match = _PROC_NAME.search(code)
        name = (match.group(1) if match else "SP").upper()
        previous = self._source_of(name)
        with self._connection.cursor() as cursor:
            try:
                cursor.execute(_statement(code))
            except oracledb.Error as exc:
                return {"ok": False, "error": _oracle_error(exc)}
            errors = _compile_errors(cursor, self.schema, name)
            try:
                if previous:
                    cursor.execute("CREATE OR REPLACE " + previous)
                else:
                    cursor.execute(f'DROP PROCEDURE "{self.schema}"."{name}"')
            except oracledb.Error:
                pass
            self._connection.commit()
        return {"ok": not errors, "error": errors}

    def _source_of(self, name: str) -> str:
        with self._connection.cursor() as cursor:
            cursor.execute(
                "SELECT text FROM all_source WHERE owner = :owner AND name = :name "
                "AND type = 'PROCEDURE' ORDER BY line", owner=self.schema, name=name)
            return "".join(row[0] for row in cursor.fetchall())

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
            try:
                cursor.execute(f'SELECT * FROM "{self.schema}"."{match}"{order} '
                               f"FETCH FIRST {int(limit)} ROWS ONLY")
                columns = [column[0] for column in (cursor.description or [])]
                fetched = cursor.fetchall()
            except oracledb.Error as exc:
                return {"ok": False, "error": _oracle_error(exc)}
        return _rows_payload(columns, fetched)

    # --- introspection --------------------------------------------------------
    def tables(self) -> list[str]:
        with self._connection.cursor() as cursor:
            return _tables(cursor, self.schema)

    def _order_by(self, table: str) -> str:
        with self._connection.cursor() as cursor:
            cursor.execute(
                "SELECT cc.column_name FROM all_constraints c "
                "JOIN all_cons_columns cc ON cc.owner = c.owner "
                "     AND cc.constraint_name = c.constraint_name "
                "WHERE c.owner = :owner AND c.table_name = :tab AND c.constraint_type = 'P' "
                "ORDER BY cc.position", owner=self.schema, tab=table)
            keys = [row[0] for row in cursor.fetchall()]
        if not keys:
            return ""
        return " ORDER BY " + ", ".join(f'"{key}"' for key in keys)


_PLSQL_DDL = re.compile(r"^\s*CREATE\s+(?:OR\s+REPLACE\s+)?(?:PROCEDURE|FUNCTION|PACKAGE|"
                        r"TRIGGER|TYPE)\b", re.IGNORECASE)


def _solver_statement(sql: str) -> str:
    """What a solver typed, ready for execute().

    A CREATE PROCEDURE is PL/SQL like an anonymous block: its final `END;` keeps the
    semicolon, or the object is created INVALID.  Plain SQL loses its terminator, as in
    `_call_statement`.
    """
    text = _statement(sql)
    if _PLSQL_DDL.match(text) or _BLOCK.match(text):
        return text
    return text.rstrip(";").strip()


def _oracle_error(exc: Exception) -> str:
    return f"{type(exc).__name__}: {exc}".strip()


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
# The PostgreSQL backend's counterpart (see the comment there).  The copy `rebuild` makes
# carries primary keys and unique constraints but no foreign keys, so legality is decided
# by the copy's own P/U constraints while the *canonical* schema's foreign keys are still
# read, so that a child column follows its parent's formula and joins keep matching.
# Work comes from the session's own statistics in v$mystat: SQL executions, which is what
# a row-by-row rewrite multiplies, and logical reads.

WORK_MEASURE = "executions"
MAX_MULTIPLIER = 10000

_NUMERIC = {"NUMBER", "FLOAT", "INTEGER", "BINARY_FLOAT", "BINARY_DOUBLE"}
_TEXTUAL = {"VARCHAR2", "NVARCHAR2", "CHAR", "NCHAR"}


def _canonical(database: str) -> str:
    return re.sub(r"[^A-Za-z0-9_]", "_", database).upper()


def _work(cursor) -> dict:
    try:
        cursor.execute(
            "SELECT n.name, s.value FROM v$mystat s "
            "JOIN v$statname n ON n.statistic# = s.statistic# "
            "WHERE n.name IN ('execute count', 'session logical reads')")
        values = {name: int(value) for name, value in cursor.fetchall()}
    except oracledb.Error:
        values = {}
    return {"executions": values.get("execute count", 0),
            "logical_reads": values.get("session logical reads", 0)}


def _delta(after: dict, before: dict) -> dict:
    return {key: after[key] - before[key] for key in after}


def _columns(cursor, schema: str, table: str) -> list[dict]:
    cursor.execute(
        "SELECT c.column_name, c.data_type, c.virtual_column, c.hidden_column, "
        "       NVL(i.generation_type, 'NONE') "
        "FROM all_tab_cols c "
        "LEFT JOIN all_tab_identity_cols i ON i.owner = c.owner "
        "     AND i.table_name = c.table_name AND i.column_name = c.column_name "
        "WHERE c.owner = :owner AND c.table_name = :tab ORDER BY c.column_id",
        owner=schema, tab=table)
    return [{"name": name, "type": kind, "virtual": virtual == "YES",
             "hidden": hidden == "YES", "identity": identity}
            for name, kind, virtual, hidden, identity in cursor.fetchall()]


def _constraint_columns(cursor, schema: str, name: str) -> list[str]:
    cursor.execute(
        "SELECT column_name FROM all_cons_columns "
        "WHERE owner = :owner AND constraint_name = :name ORDER BY position",
        owner=schema, name=name)
    return [row[0] for row in cursor.fetchall()]


def _keys(cursor, copy: str, canonical: str, tables: list[str]) -> tuple[dict, dict]:
    """PK/UNIQUE columns per table in the copy; foreign keys from the canonical schema."""
    keys: dict = {table: set() for table in tables}
    cursor.execute(
        "SELECT table_name, constraint_name FROM all_constraints "
        "WHERE owner = :owner AND constraint_type IN ('P', 'U')", owner=copy)
    for table, name in cursor.fetchall():
        if table in keys:
            keys[table].update(_constraint_columns(cursor, copy, name))

    references: dict = {}
    cursor.execute(
        "SELECT c.table_name, c.constraint_name, c.r_owner, c.r_constraint_name "
        "FROM all_constraints c WHERE c.owner = :owner AND c.constraint_type = 'R'",
        owner=canonical)
    for table, name, r_owner, r_name in cursor.fetchall():
        if table not in keys:
            continue
        cursor.execute(
            "SELECT table_name FROM all_constraints "
            "WHERE owner = :owner AND constraint_name = :name", owner=r_owner, name=r_name)
        row = cursor.fetchone()
        if row is None or row[0] not in keys:
            continue
        own = _constraint_columns(cursor, canonical, name)
        other = _constraint_columns(cursor, r_owner, r_name)
        for left, right in zip(own, other):
            references[(table, left)] = (row[0], right)
    return keys, references


def _stride(cursor, schema: str, table: str, column: str) -> int:
    cursor.execute(f'SELECT MAX("{column}") - MIN("{column}") + 1 FROM "{schema}"."{table}"')
    value = cursor.fetchone()[0]
    return max(1, int(value)) if value is not None else 1


def _ordered(tables: list[str], references: dict) -> list[str]:
    parents = {table: set() for table in tables}
    for (table, _), (referenced, _) in references.items():
        if referenced != table and referenced in parents:
            parents[table].add(referenced)
    out, pending = [], list(tables)
    while pending:
        ready = [t for t in pending if parents[t] <= set(out)]
        if not ready:
            ready = [pending[0]]
        out += ready
        pending = [t for t in pending if t not in ready]
    return out


def scale_tables(cursor, schema: str, canonical: str, tables: list[str],
                 target_rows: int) -> dict:
    """Multiply every table's rows up to about `target_rows` inside the private copy."""
    columns = {table: _columns(cursor, schema, table) for table in tables}
    keys, references = _keys(cursor, schema, canonical, tables)
    counts = {}
    for table in tables:
        cursor.execute(f'SELECT COUNT(*) FROM "{schema}"."{table}"')
        counts[table] = int(cursor.fetchone()[0])

    strides: dict = {}
    applied: dict = {}
    for table in _ordered(tables, references):
        rows = counts[table]
        wanted = min(MAX_MULTIPLIER, math.ceil(target_rows / rows)) if rows else 1
        key_columns = keys[table]
        if key_columns and all((table, col) in references for col in key_columns):
            for col in key_columns:
                parent = references[(table, col)][0]
                wanted = min(wanted, applied.get(parent, wanted if parent == table else 1))
        if wanted <= 1 or rows == 0 or any(
                col["identity"] == "ALWAYS" for col in columns[table]):
            applied[table] = 1
            continue

        names, exprs, supported = [], [], True
        for col in columns[table]:
            if col["virtual"] or col["hidden"]:
                continue
            name, kind = col["name"], col["type"]
            quoted = f's."{name}"'
            reference = references.get((table, name))
            if reference is not None and (reference[0] == table
                                          or applied.get(reference[0], 1) > 1):
                parent, parent_col = reference
                copies = wanted if parent == table else applied[parent]
                g = f"MOD(gen.g, {copies})"
                if kind in _NUMERIC:
                    strides.setdefault((parent, parent_col),
                                       _stride(cursor, schema, parent, parent_col))
                    expr = f"({quoted} - {g} * {strides[(parent, parent_col)]})"
                elif kind in _TEXTUAL:
                    expr = (f"(CASE WHEN {g} = 0 THEN {quoted} "
                            f"ELSE {quoted} || '#' || {g} END)")
                else:
                    supported = False
                    break
            elif name in key_columns:
                if kind in _NUMERIC:
                    strides.setdefault((table, name), _stride(cursor, schema, table, name))
                    expr = f"({quoted} - gen.g * {strides[(table, name)]})"
                elif kind in _TEXTUAL:
                    expr = f"({quoted} || '#' || gen.g)"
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

        statement = (f'INSERT INTO "{schema}"."{table}" ({", ".join(names)}) '
                     f'SELECT {", ".join(exprs)} FROM "{schema}"."{table}" s, '
                     f"(SELECT LEVEL AS g FROM dual CONNECT BY LEVEL <= {wanted - 1}) gen")
        cursor.execute("SAVEPOINT scale")
        try:
            cursor.execute(statement)
            applied[table] = wanted
        except oracledb.Error:
            cursor.execute("ROLLBACK TO SAVEPOINT scale")
            applied[table] = 1
    return applied


def measure(database: str, preamble: list[str], procedure: str, calls: list[str],
            *, scale_rows: int = 0, statement_timeout_ms: int = 30000) -> Measure:
    """Rebuild the private copy, create the procedures, scale, run the calls, account."""
    result = Measure()
    try:
        schema = rebuild(database)
    except Exception as exc:  # noqa: BLE001 - reported as a create failure, not raised
        result.create_error = f"schema rebuild failed: {type(exc).__name__}: {exc}"
        return result

    connection = _connection()
    connection.call_timeout = int(statement_timeout_ms)
    with connection.cursor() as cursor:
        cursor.execute(f'ALTER SESSION SET CURRENT_SCHEMA = "{schema}"')
        tables = _tables(cursor, schema)
        for source in [*preamble, procedure]:
            name = _PROC_NAME.search(source)
            try:
                cursor.execute(_statement(source))
            except oracledb.Error as exc:
                result.create_error = f"{type(exc).__name__}: {exc}"
                return result
            errors = _compile_errors(cursor, schema, name.group(1) if name else "SP")
            if errors:
                result.create_error = errors
                return result
        connection.commit()
        if scale_rows:
            result.scaled = scale_tables(cursor, schema, _canonical(database), tables,
                                         scale_rows)

        result.ok = True
        totals = {"executions": 0, "logical_reads": 0}
        for call in calls:
            before = _work(cursor)
            cursor.execute("SAVEPOINT btcall")
            started = time.perf_counter()
            try:
                cursor.execute(_call_statement(call))
                elapsed = time.perf_counter() - started
            except oracledb.Error as exc:
                try:
                    cursor.execute("ROLLBACK TO SAVEPOINT btcall")
                except oracledb.Error:
                    pass
                result.ok = False
                result.error = f"{type(exc).__name__}: {exc}"
                result.per_call.append({"ok": False, "seconds": 0.0, "work": {}})
                break
            delta = _delta(_work(cursor), before)
            for key in totals:
                totals[key] += delta[key]
            result.seconds += elapsed
            result.per_call.append({"ok": True, "seconds": round(elapsed, 6),
                                    "work": delta})
        result.work = totals
        result.final_state = state_hash(_read(cursor, schema, tables))
    return result
