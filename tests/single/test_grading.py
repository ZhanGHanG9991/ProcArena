"""The grading criterion of design 5, and the recipe checks that decide a record.

Everything here runs without a model and without a database: what is under test is the
criterion itself -- what a submission is, how it becomes a procedure, and what is checked
beyond EX -- not whether any particular procedure is correct.
"""

from __future__ import annotations

from procarena.single import grading
from procarena.single.recipes import a2, a4, b4, c1

GOLD = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
        'BEGIN UPDATE "A" SET "x" = 1 WHERE "id" < para_id; '
        'CALL sp_part1(para_id); END; $$;')


def _record(**overrides) -> dict:
    record = {"task_id": "t", "scenario": "a5", "gold_plsql": GOLD, "calls": [],
              "grading": {"submission": "procedure", "checks": ["ex"]},
              "db_context": {"database": "d", "dialect": "postgres", "preamble": []},
              "single_turn": {"hidden": {}}}
    record.update(overrides)
    return record


# --- submission normalisation ---------------------------------------------------------

def test_a_procedure_submission_passes_through():
    procedure, problem = grading.normalise(_record(), GOLD, {})
    assert procedure == GOLD and not problem


def test_a_diff_submission_is_applied_before_grading():
    buggy = "one\ntwo\nthree"
    record = _record(grading={"submission": "diff", "checks": ["ex"],
                              "against": "buggy_procedure.sql"})
    payload = {"edits": [{"line": 2, "old": "two", "new": "TWO"}]}
    procedure, problem = grading.normalise(record, payload,
                                           {"buggy_procedure.sql": buggy})
    assert not problem and procedure == "one\nTWO\nthree"


def test_a_diff_that_does_not_apply_is_a_failed_submission():
    record = _record(grading={"submission": "diff", "checks": ["ex"],
                              "against": "buggy_procedure.sql"})
    _, problem = grading.normalise(record, {"edits": [{"line": 1, "old": "nope",
                                                       "new": "x"}]},
                                   {"buggy_procedure.sql": "one\ntwo"})
    assert "does not match" in problem


def test_a_diff_submitted_as_json_text_is_accepted():
    record = _record(grading={"submission": "diff", "checks": ["ex"],
                              "against": "buggy_procedure.sql"})
    procedure, problem = grading.normalise(
        record, '{"edits": [{"line": 1, "old": "one", "new": "ONE"}]}',
        {"buggy_procedure.sql": "one\ntwo"})
    assert not problem and procedure.startswith("ONE")


# --- A5's one extra check --------------------------------------------------------------

def test_component_usage_sees_an_inlined_component():
    assert grading.component_usage(GOLD, ["sp_part1"]) == []
    inlined = GOLD.replace("CALL sp_part1(para_id);", 'UPDATE "B" SET "y" = 1;')
    assert grading.component_usage(inlined, ["sp_part1"]) == ["sp_part1"]


def test_component_usage_ignores_a_mention_in_a_comment():
    faked = GOLD.replace("CALL sp_part1(para_id);", "-- CALL sp_part1(para_id);")
    assert grading.component_usage(faked, ["sp_part1"]) == ["sp_part1"]


# --- the instruction the prompt writer is given ----------------------------------------

def test_the_submission_instruction_matches_the_criterion():
    assert "complete stored procedure" in grading.instruction(
        {"submission": "procedure"})
    diff_text = grading.instruction({"submission": "diff",
                                     "against": "buggy_procedure.sql"})
    assert "buggy_procedure.sql" in diff_text and '"edits"' in diff_text


# --- recipe checks that need no model ---------------------------------------------------

class _Base:
    """The two attributes the mechanical halves of a recipe read."""

    def __init__(self, sql, record=None):
        self.modified_plsql = sql
        self.record = record or {}
        self.task_id = "t"
        self.scenario = "x"


class _Config:
    a4_max_slot_share = 0.5
    a4_target_slots = False
    b4_max_hole_share = 0.6
    b4_min_hole_share = 0.0
    b4_min_statements = 2
    b1_anchor = "input"


def test_a4_refuses_a_template_that_is_mostly_slots():
    """At that point it is synthesis with decoration, not instantiation."""
    config = _Config()
    assert a4.applicable(_Base(GOLD), config) is None
    config.a4_max_slot_share = 0.01
    assert a4.applicable(_Base(GOLD), config) == "slot_share_too_high"


def test_a4_refuses_a_gold_that_already_contains_a_placeholder():
    assert a4.applicable(_Base(GOLD.replace('"x" = 1', '"x" = {SLOT_1}')),
                         _Config()) == "placeholder_collision"


def test_c1_refuses_a_read_only_gold():
    """Out of scope until scoring supports return values or result sets."""
    read_only = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
                 'DECLARE n integer; BEGIN SELECT count(*) INTO n FROM "A"; END; $$;')
    assert c1.applicable(_Base(read_only), _Config()) == "no_observable_writes"
    assert c1.applicable(_Base(GOLD), _Config()) is None


def test_a4_target_slots_raise_the_share_they_are_gated_on():
    """The knob widens the policy, so the same cap now bites -- which is the point."""
    config = _Config()
    _, narrow = a4._slots(_Base(GOLD), config)
    config.a4_target_slots = True
    _, wide = a4._slots(_Base(GOLD), config)
    assert len(wide) > len(narrow)
    assert "target" in {span.kind for span in wide}


HOLED = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
         'BEGIN UPDATE "A" SET "x" = 1 WHERE "id" < para_id; '
         'IF para_id > 0 THEN DELETE FROM "A" WHERE "x" = 2; END IF; '
         'UPDATE "A" SET "x" = 3; UPDATE "A" SET "x" = 4; END; $$;')


def _shares(source, config):
    return [len(source[run[0].start:run[-1].end]) / len(source)
            for _, _, run in b4._candidates(_Base(source), config)]


def test_b4_hole_floor_rejects_a_hole_the_cap_would_have_admitted():
    """0.036 to 0.60 was the measured range with a cap alone; the floor is the knob."""
    config = _Config()
    config.b4_max_hole_share = 0.9
    shares = _shares(HOLED, config)
    assert shares and min(shares) < max(shares), "need a spread to gate on"

    config.b4_min_hole_share = max(shares)
    assert _shares(HOLED, config) == [max(shares)]

    config.b4_min_hole_share = max(shares) + 0.01
    assert b4.applicable(_Base(HOLED), config) == "hole_too_small"


def test_b4_min_statements_is_never_lowered_below_the_designed_floor():
    """`--b4-min-statements 1` must not turn a completion into a one-liner."""
    config = _Config()
    config.b4_max_hole_share = 0.9
    config.b4_min_statements = 1
    runs = b4._candidates(_Base(HOLED), config)
    assert runs and all(len(run) >= b4.MIN_STATEMENTS for _, _, run in runs)


def test_b4_refuses_a_hole_it_cannot_cut():
    """Two statements and no control structure is a one-line completion."""
    assert b4.applicable(_Base(GOLD), _Config()) == "hole_too_small"


def test_a2_coverage_finds_a_literal_the_document_never_mentions():
    base = _Base(GOLD, {"schema": {"schema_items": [
        {"table_name": "A", "column_names": ["id", "x"], "pk_indicators": [1, 0]}]}})
    items = a2.inventory(base)
    assert "A" in items["tables"] and "para_id" in items["parameters"]
    assert "update:A" in items["operations"]
    assert a2.missing_from("", items)
    covered = " ".join(items["parameters"] + items["tables"] + items["columns"]
                       + items["numbers"]) + " rows are updated"
    assert a2.missing_from(covered, items) == []


# --- C1's occurrence-keyed constants ----------------------------------------------------

C1_GOLD = ('CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$ '
           'BEGIN UPDATE "A" SET "total" = "total" + 1 WHERE "id" = para_id; '
           'DELETE FROM "A" WHERE "kind" = 1; END; $$;')


def test_c1_carves_one_slot_per_occurrence_not_per_value():
    """The literal `1` is an increment here and a filter value there.

    Per value there is no name that fits both, and the record used to be discarded.
    Per occurrence each site gets its own slot and the record survives.
    """
    body, names, params, literals = c1._carve(_Base(C1_GOLD))
    values = [span.text(C1_GOLD) for span in literals]
    assert values.count("1") == 2          # two occurrences...
    assert len(set(values)) < len(values)  # ...of one value


def test_c1_context_shows_the_site_a_constant_sits_in():
    """The name has to be readable off the site, so the site is what the model is shown."""
    body, _, _, literals = c1._carve(_Base(C1_GOLD))
    increment = c1._context(C1_GOLD, body, literals[0])
    filter_value = c1._context(C1_GOLD, body, literals[1])
    assert "<<1>>" in increment and "<<1>>" in filter_value
    assert '"total" + <<1>>' in increment
    assert '"kind" = <<1>>' in filter_value


def test_c1_substitution_survives_one_value_under_two_names():
    """What per-occurrence naming gives up is value->name injectivity. Nothing needs it."""
    from procarena.single.carve import replace, substitute

    body, _, params, literals = c1._carve(_Base(C1_GOLD))
    chosen = ["{STEP}", "{TARGET_KIND}"]
    bindings = {name: span.text(C1_GOLD) for name, span in zip(chosen, literals)}
    assert len(set(bindings.values())) == 1        # both are "1"
    core = replace(C1_GOLD, list(zip(literals, chosen)))
    assert substitute(core, bindings) == C1_GOLD


def test_c1_placeholder_names_must_still_resolve_to_one_value():
    """The constraint that survives: a name maps to exactly one value, or nothing works."""
    from procarena.single.carve import substitute
    ambiguous = "{N} and {N}"
    # One name, one value: fine.
    assert substitute(ambiguous, {"{N}": "1"}) == "1 and 1"
    # A name that would have to be two values at once cannot be expressed at all --
    # which is why the recipe rejects it at build time rather than at substitution.
