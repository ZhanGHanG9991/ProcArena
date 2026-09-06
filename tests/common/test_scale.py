"""Scaling and measuring against the live PostgreSQL container; skipped when it is absent.

The two properties B2 rests on: the scaled copy keeps every key legal and vanishes with
the rollback, and the work counters are the same number every time.
"""

from __future__ import annotations

import pytest

from procarena.common.config import load_env
from procarena.common.db import postgres as pg

DATABASE = "restaurant_1"
GOLD = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
        'DECLARE r RECORD; BEGIN '
        'FOR r IN SELECT "StuID" FROM "Student" WHERE "StuID" < para_id LOOP '
        '  UPDATE "Student" SET "Age" = "Age" + 1 WHERE "StuID" = r."StuID"; '
        'END LOOP; END; $$;')
SET_BASED = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
             'BEGIN UPDATE "Student" SET "Age" = "Age" + 1 WHERE "StuID" < para_id; '
             'END; $$;')
CALLS = ["CALL sp(10);", "CALL sp(1000);"]


@pytest.fixture(scope="module")
def live():
    load_env()
    try:
        pg.preflight(DATABASE)
    except SystemExit as error:
        pytest.skip(f"no PostgreSQL: {error}")
    yield
    pg.close()


def _count(table: str) -> int:
    connection = pg._connection(DATABASE)
    try:
        with connection.cursor() as cursor:
            cursor.execute(f'SELECT count(*) FROM public."{table}"')
            return cursor.fetchone()[0]
    finally:
        connection.rollback()


def test_scaling_multiplies_rows_and_rolls_back(live):
    before = _count("Student")
    connection = pg._connection(DATABASE)
    try:
        with connection.cursor() as cursor:
            applied = pg.scale_tables(cursor, pg._user_tables(cursor), 1000)
            assert applied["Student"] > 1
            cursor.execute('SELECT count(*) FROM public."Student"')
            assert cursor.fetchone()[0] == before * applied["Student"]
            # Every scaled table still has a legal primary key: the inserts succeeded.
            assert all(multiplier >= 1 for multiplier in applied.values())
    finally:
        connection.rollback()
    assert _count("Student") == before


def test_measure_is_deterministic_in_work_and_state(live):
    first = pg.measure(DATABASE, [], GOLD, CALLS, scale_rows=1000)
    second = pg.measure(DATABASE, [], GOLD, CALLS, scale_rows=1000)
    assert first.ok and second.ok
    assert first.work == second.work
    assert first.final_state == second.final_state
    assert first.scaled == second.scaled
    assert len(first.per_call) == len(CALLS)


def test_a_row_by_row_loop_does_more_work_than_the_set_based_statement(live):
    loop = pg.measure(DATABASE, [], GOLD, CALLS, scale_rows=1000)
    single = pg.measure(DATABASE, [], SET_BASED, CALLS, scale_rows=1000)
    assert loop.ok and single.ok
    assert loop.final_state == single.final_state
    assert loop.work["scans"] > single.work["scans"]
