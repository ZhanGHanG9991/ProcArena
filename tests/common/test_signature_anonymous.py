"""The anonymised signature: what it drops, what it must not drop.

The call suite is positional (`CALL sp(1010, 'M', 1, ...)`), so a parameter's *name* is
never load-bearing for EX while its position, type and mode always are.  That asymmetry is
what lets the names go, and these tests pin both halves of it.
"""

from __future__ import annotations

from procarena.common.plsql import signature
from procarena.multi import surfaces

POSTGRES = ("CREATE OR REPLACE PROCEDURE sp(para_StuID integer, para_Sex text, "
            "para_ResTypeID integer, para_ResTypeDescription text, para_Rating integer) "
            "LANGUAGE plpgsql AS $$ BEGIN END $$;")
PG_MODES = ("CREATE PROCEDURE sp(IN para_a integer, INOUT para_b numeric(10,2), "
            "para_c text) LANGUAGE plpgsql AS $$ BEGIN END $$;")
ORACLE = ("CREATE OR REPLACE PROCEDURE sp(para_Sex IN VARCHAR2, para_n IN OUT NUMBER, "
          "para_z OUT VARCHAR2) AS BEGIN NULL; END;")


def test_names_go_and_types_and_order_stay():
    assert signature(POSTGRES).anonymous == (
        "sp(arg1 integer, arg2 text, arg3 integer, arg4 text, arg5 integer)")


def test_no_parameter_name_survives():
    anonymous = signature(POSTGRES).anonymous
    for name in ("para_StuID", "para_Sex", "para_ResTypeID",
                 "para_ResTypeDescription", "para_Rating"):
        assert name.lower() not in anonymous.lower()


def test_postgres_writes_the_mode_before_the_name():
    assert signature(PG_MODES).anonymous == (
        "sp(IN arg1 integer, INOUT arg2 numeric(10,2), arg3 text)")


def test_oracle_writes_the_mode_after_the_name():
    """`para_Sex IN VARCHAR2` -- the name is the first token here, not the mode."""
    assert signature(ORACLE).anonymous == (
        "sp(arg1 IN VARCHAR2, arg2 IN OUT NUMBER, arg3 OUT VARCHAR2)")


def test_arity_is_preserved_everywhere():
    for sql in (POSTGRES, PG_MODES, ORACLE):
        parsed = signature(sql)
        assert parsed.anonymous.count(",") == parsed.text.count(",")


def test_the_anonymised_form_still_segments_for_the_multi_turn_stage():
    """multi/surfaces finds the parameter list by scanning for `sp(` and matching
    brackets, and the multi-turn stage freezes whatever it finds.  Renaming the
    parameters must not move that boundary."""
    for sql in (POSTGRES, PG_MODES, ORACLE):
        text = (f"The procedure signature is exactly {signature(sql).anonymous}. "
                f"Return the complete procedure and nothing else.")
        surface = surfaces.segment_prompt(text)
        frozen = [span for span in surface.frozen if span.kind == "signature"]
        assert len(frozen) == 1
        assert text[frozen[0].start:frozen[0].end] == signature(sql).anonymous
