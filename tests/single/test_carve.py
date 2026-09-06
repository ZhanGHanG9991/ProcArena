"""The carver, against the shapes that actually broke it.

Every identity check in the single-turn design rests on span replacement being exactly
reversible, so what is tested here is reversibility, plus the two structural facts the
recipes depend on: that a single-line procedure carves the same as a formatted one, and
that a body which is one big IF still offers a run of sibling statements to cut.
"""

from __future__ import annotations

import pytest

from procarena.single import carve

FORMATTED = '''CREATE OR REPLACE PROCEDURE sp(para_id integer, para_name text)
LANGUAGE plpgsql AS $$
DECLARE
    total integer;
BEGIN
    total := 0;
    UPDATE "Student" SET "Sex" = 'INACTIVE' WHERE "StuID" < para_id;
    IF para_id > 10 THEN
        DELETE FROM "Student" WHERE "Name" = para_name;
        total := total + 1;
    END IF;
END;
$$;'''

ONE_LINE = " ".join(FORMATTED.split())

NESTED = '''CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$
BEGIN
    IF para_id > 0 THEN
        UPDATE "A" SET "x" = 1;
        DELETE FROM "A" WHERE "x" = 2;
        UPDATE "A" SET "x" = 3;
    END IF;
END;
$$;'''


def test_body_excludes_the_wrapper_and_the_block_delimiters():
    body = carve.body_span(FORMATTED)
    text = body.text(FORMATTED)
    assert "CREATE OR REPLACE" not in text
    assert "DECLARE" not in text
    assert text.strip().startswith("total := 0;")
    assert text.strip().endswith("END IF;")


def test_statements_do_not_split_inside_a_compound_statement():
    spans = carve.statements(FORMATTED)
    assert len(spans) == 3          # assignment, UPDATE, the whole IF
    assert spans[-1].text(FORMATTED).strip().startswith("IF para_id > 10 THEN")


def test_layout_does_not_change_the_carve():
    """Six of the twenty-six PostgreSQL golds are a single line."""
    assert len(carve.statements(ONE_LINE)) == len(carve.statements(FORMATTED))
    assert len(carve.expression_slots(ONE_LINE, carve.body_span(ONE_LINE))) == \
           len(carve.expression_slots(FORMATTED, carve.body_span(FORMATTED)))


@pytest.mark.parametrize("source", [FORMATTED, ONE_LINE, NESTED])
def test_slot_substitution_is_exactly_reversible(source):
    slots = carve.expression_slots(source, carve.body_span(source))
    names = [f"{{SLOT_{index}}}" for index in range(1, len(slots) + 1)]
    template = carve.replace(source, list(zip(slots, names)))
    bindings = {name: span.text(source) for name, span in zip(names, slots)}
    assert carve.substitute(template, bindings) == source


def test_slots_take_semantics_and_leave_structure():
    source = FORMATTED
    slots = carve.expression_slots(source, carve.body_span(source))
    texts = [span.text(source) for span in slots]
    assert "'INACTIVE'" in texts                      # the value
    assert '"StuID" < para_id' in texts               # the predicate
    assert "para_id > 10" in texts                    # the condition
    names = [f"{{SLOT_{index}}}" for index in range(1, len(slots) + 1)]
    template = carve.replace(source, list(zip(slots, names)))
    for keyword in ("UPDATE", "DELETE FROM", "IF", "END IF", "SET"):
        assert keyword in template


def test_where_current_of_is_left_alone():
    """It is control flow wearing a predicate's clothes; blanking it removes structure."""
    source = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
              'DECLARE c CURSOR FOR SELECT * FROM "A"; BEGIN '
              'UPDATE "A" SET "x" = 1 WHERE CURRENT OF c; END; $$;')
    slots = carve.expression_slots(source, carve.body_span(source))
    assert all("CURRENT OF" not in span.text(source) for span in slots)


def test_regions_reach_the_siblings_inside_a_single_if():
    """A body that is one statement has nothing to cut; one level down it has three."""
    assert len(carve.statements(NESTED)) == 1
    best = max(len(carve.statements(NESTED, region))
               for region in carve.regions(NESTED))
    assert best == 3


def test_parameters_come_back_in_signature_order():
    assert carve.parameters(FORMATTED) == ["para_id", "para_name"]


def test_replace_refuses_overlapping_spans():
    spans = [(carve.Span(0, 10), "a"), (carve.Span(5, 15), "b")]
    with pytest.raises(ValueError, match="overlapping"):
        carve.replace("0123456789abcdef", spans)


def test_substitute_is_not_confused_by_a_placeholder_prefix():
    """{SLOT_1} must not be matched inside {SLOT_12}."""
    assert carve.substitute("{SLOT_1}|{SLOT_12}",
                            {"{SLOT_1}": "one", "{SLOT_12}": "twelve"}) == "one|twelve"


def test_the_if_in_end_if_is_not_a_branch():
    """`END IF` closes; reading its IF as an opener swallows every closer that follows."""
    source = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
              'BEGIN LOOP IF para_id > 1 THEN UPDATE "A" SET "x" = 1; END IF; '
              'END LOOP; IF para_id > 2 THEN DELETE FROM "A"; END IF; END; $$;')
    slots = carve.expression_slots(source, carve.body_span(source))
    for span in slots:
        text = span.text(source)
        assert "END IF" not in text and "END LOOP" not in text, text
    assert {"para_id > 1", "para_id > 2"} <= {span.text(source) for span in slots}


# --- the fourth slot kind (single design 4, A4) ----------------------------------------

MULTI_SET = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
             'DECLARE c CURSOR FOR SELECT * FROM "A"; BEGIN '
             'UPDATE "Products" SET "parent_product_id" = para_id + 1, '
             '"product_color" = \'red\' WHERE "id" > para_id; '
             'UPDATE "A" SET "x" = 1 WHERE CURRENT OF c; END; $$;')


def test_targets_are_off_unless_asked():
    """The default policy is the designed one: expressions only, never the column."""
    slots = carve.expression_slots(MULTI_SET, carve.body_span(MULTI_SET))
    assert not [span for span in slots if span.kind == "target"]


def test_targets_take_the_column_of_every_assignment():
    slots = carve.expression_slots(MULTI_SET, carve.body_span(MULTI_SET), targets=True)
    targets = [span.text(MULTI_SET) for span in slots if span.kind == "target"]
    assert targets == ['"parent_product_id"', '"product_color"', '"x"']
    # The values are still taken, and the predicate is still one span of its own.
    assert {'para_id + 1', "'red'", '1'} <= {span.text(MULTI_SET) for span in slots}
    assert '"id" > para_id' in {span.text(MULTI_SET) for span in slots}


def test_a_target_never_swallows_the_separator_or_the_where():
    """Substitution has to invert, so `=`, `,` and `WHERE` stay in the template."""
    slots = carve.expression_slots(MULTI_SET, carve.body_span(MULTI_SET), targets=True)
    for span in slots:
        text = span.text(MULTI_SET)
        assert "=" not in text and "," not in text.replace("','", "")
        assert "WHERE" not in text.upper()


def test_target_slots_still_substitute_back_character_for_character():
    """A4's identity check is total, and a new slot kind may not weaken it."""
    body = carve.body_span(MULTI_SET)
    spans = list(carve.expression_slots(MULTI_SET, body, targets=True))
    names = [f"{{SLOT_{index}}}" for index in range(1, len(spans) + 1)]
    bindings = {name: span.text(MULTI_SET) for name, span in zip(names, spans)}
    template = carve.replace(MULTI_SET, list(zip(spans, names)))
    assert carve.substitute(template, bindings) == MULTI_SET
    assert "CURRENT OF c" in template
