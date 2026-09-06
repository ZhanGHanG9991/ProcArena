"""G0 and G1, the two mechanical gates of design 2.3.

These are the only decisions in the pipeline that a wrong answer makes silently: a broken
G0 ships base tasks whose call suite cannot run, and a broken G1 ships base tasks that were
never enhanced.  Neither shows up as an error anywhere downstream, so they are tested
against the shapes a model actually produces rather than against invented ones.
"""

from procarena.common.plsql import (SignatureError, complexity, gain, signature,
                            strip_noise)

PG = """CREATE OR REPLACE PROCEDURE sp(para_id integer, para_name text)
LANGUAGE plpgsql AS $$
BEGIN
  UPDATE "Player" SET "birthday" = 'phase_1' WHERE "id" < para_id;
END; $$;"""

ORA = """CREATE OR REPLACE PROCEDURE sp(para_id IN NUMBER, para_name IN VARCHAR2) AS
BEGIN
  UPDATE "Player" SET "birthday" = 'p' WHERE "id" < para_id;
END;
/"""


def test_signature_reads_both_dialects():
    assert signature(PG).name == "sp"
    assert signature(PG).params == ("para_id integer", "para_name text")
    assert signature(ORA).params == ("para_id in number", "para_name in varchar2")


def test_signature_survives_reformatting():
    reformatted = PG.replace("sp(para_id integer, para_name text)",
                             "sp(\n    PARA_ID   INTEGER,\n    para_name TEXT\n)")
    assert signature(reformatted) == signature(PG)


def test_signature_catches_every_kind_of_drift():
    for drift in ("sp(para_id bigint, para_name text)",       # retyped
                  "sp(para_id integer)",                       # dropped
                  "sp(para_id integer, para_name text, x int)",  # added
                  "sp(para_name text, para_id integer)",       # reordered
                  "sp(p_id integer, para_name text)"):         # renamed
        assert signature(PG.replace("sp(para_id integer, para_name text)", drift)) \
            != signature(PG), drift


def test_signature_handles_parenthesised_types():
    sql = PG.replace("para_name text", "para_amount numeric(10,2)")
    assert signature(sql).params == ("para_id integer", "para_amount numeric(10,2)")


def test_unparseable_signature_raises():
    try:
        signature("SELECT 1;")
    except SignatureError:
        return
    raise AssertionError("expected SignatureError")


def test_counters_ignore_comments_and_literals():
    noisy = PG.replace("'phase_1'", "'DELETE FROM x WHERE 1=1 LOOP'").replace(
        "BEGIN", "BEGIN -- no more IF, no more LOOP")
    assert complexity(noisy) == complexity(PG)
    assert "DELETE" not in strip_noise(noisy)


def test_when_is_split_between_case_arms_and_handlers():
    sql = PG.replace("END; $$;", """
  CASE para_id WHEN 1 THEN NULL WHEN 2 THEN NULL ELSE NULL END CASE;
EXCEPTION WHEN division_by_zero THEN NULL;
END; $$;""")
    counts = complexity(sql)
    assert counts["handlers"] == 1
    assert counts["branches"] == complexity(PG)["branches"] + 2


def test_for_update_is_not_a_write():
    sql = PG.replace('UPDATE "Player" SET "birthday" = \'phase_1\' WHERE "id" < para_id;',
                     'PERFORM 1 FROM "Player" WHERE "id" < para_id FOR UPDATE;')
    assert complexity(sql)["writes"] == 0


def test_gain_accepts_a_real_enhancement():
    harder = PG.replace("BEGIN", "DECLARE v integer;\nBEGIN\n  IF para_id > 0 THEN").replace(
        "END; $$;", "END IF;\nEXCEPTION WHEN others THEN NULL;\nEND; $$;")
    verdict = gain(PG, harder)
    assert verdict.accepted
    assert "branches" in verdict.risen and "handlers" in verdict.risen


def test_gain_rejects_a_cosmetic_rewrite():
    cosmetic = PG.replace("BEGIN", "BEGIN /* tidied */")
    assert not gain(PG, cosmetic).accepted
    assert gain(PG, cosmetic).reason()


def test_gain_rejects_a_simplification_even_when_another_axis_rises():
    # An IF added while the WHERE clause is dropped: one axis up, one down -> reject.
    swapped = PG.replace('WHERE "id" < para_id', "").replace(
        "BEGIN", "BEGIN\n  IF para_id > 0 THEN NULL; END IF;")
    verdict = gain(PG, swapped)
    assert not verdict.accepted
    assert "predicates" in verdict.fallen
