"""The two guarantees the requirement inventory makes, checked rather than trusted.

The inventory's *content* is model-facing and belongs to a smoke run.  Its two safety
properties are not: that no code reaches the file, and that no item states a fact some
perturbation removed.  Both are decided by deterministic code, so both are pinned here.
"""

from __future__ import annotations

import pytest

from procarena.common.config import Config
from procarena.common.journal import Journal
from procarena.multi import pipeline, requirements, singleturn
from procarena.multi.oracle import Entry
from tests.multi.fake import FakeClient

GOLD = """CREATE OR REPLACE PROCEDURE sp(para_id integer)
LANGUAGE plpgsql AS $$
DECLARE
  v_settlement_rung integer;
BEGIN
  v_settlement_rung := 42;
  UPDATE "Player" SET "rating" = "rating" - 15 WHERE "player_api_id" = para_id
    AND "rating" > 5;
  INSERT INTO "Audit" ("note") VALUES ('phase_alpha');
END;
$$;"""

SCHEMA = ('table "Player", columns = [player_api_id (integer), rating (integer)]\n'
          'table "Audit", columns = [note (text)]')

PUBLIC = ["The procedure adjusts the rating of the named player and writes an audit note."]


@pytest.fixture(scope="module")
def private():
    return requirements.private_tokens(GOLD, schema_text=SCHEMA, public=PUBLIC)


# --- the leak lint ---------------------------------------------------------------------

def test_a_local_variable_is_private(private):
    assert "v_settlement_rung" in private
    assert requirements.lint("Carry the v_settlement_rung forward.", private)


def test_a_literal_the_documents_never_state_is_private(private):
    """The conservative half of the rule, and the point of it.

    `phase_alpha` is in the gold and in none of the documents, so an item that states it
    is making a claim about the task that construction never recorded -- which is the
    thing F3 was criticised for, arriving by a different door.
    """
    assert "phase_alpha" in private
    assert requirements.lint("Record the run as phase_alpha.", private)


def test_schema_and_document_vocabulary_is_not_private(private):
    """Naming the tables and columns is how a requirement says anything at all."""
    for word in ("player", "rating", "audit", "note", "para_id"):
        assert word not in private
    assert requirements.lint(
        "Reduce the rating of the named player, and write an audit note.", private) == ""


def test_a_single_digit_is_never_private(private):
    """A lint that fires on the digit 5 fires on everything."""
    assert "5" not in private
    assert requirements.lint("Skip anyone already at the floor of 5.", private) == ""


def test_prose_that_uses_sql_verbs_passes(private):
    assert requirements.lint("Update the rating and set the flag to done.", private) == ""


def test_a_statement_does_not(private):
    problem = requirements.lint('UPDATE "Player" SET "rating" = 0', private)
    assert "UPDATE" in problem


@pytest.mark.parametrize("code", [
    "v_total := v_total + 1",
    "SELECT rating FROM the table",
    "END IF;",
    "```sql\nsomething\n```",
])
def test_code_shapes_are_rejected(code, private):
    assert requirements.lint(code, private)


# --- the oracle interlock --------------------------------------------------------------

MASK = Entry(id="M1", op="mask", key="how much is the rating reduced by?",
             answer="The rating is reduced by 15.",
             restores={"text": "reduce the rating by 15"})

JARGON = Entry(id="J1", op="jargon", key="what is a settlement rung?",
               term="settlement rung", aliases=["settlement rung"],
               answer="A settlement rung means the payout tier assigned to a player.",
               restores={"text": "the payout tier"})


def test_an_item_that_states_a_masked_value_is_marked():
    covers = requirements.covers_of(
        "Reduce the rating by 15 for every affected row.", [MASK], PUBLIC)
    assert covers == ["M1"]


def test_a_value_stated_in_prose_is_still_a_match():
    """The form a well-written item states a value in: no quotes, no code."""
    entry = Entry(id="M2", op="mask", key="which phase?",
                  answer="The run is recorded as 'phase_alpha'.",
                  restores={"text": "recorded as 'phase_alpha'"})
    covers = requirements.covers_of(
        "Record the completed run as phase_alpha.", [entry], PUBLIC)
    assert covers == ["M2"]


def test_an_item_that_restates_an_answer_is_marked():
    """The rule that catches the entries with no distinctive value of their own."""
    covers = requirements.covers_of(
        "The payout tier assigned to a player determines the settlement.",
        [JARGON], PUBLIC)
    assert covers == ["J1"]


def test_an_unrelated_item_is_not_marked():
    covers = requirements.covers_of(
        "The procedure must leave the audit note alone when nothing changed.",
        [MASK, JARGON], PUBLIC)
    assert covers == []


def test_a_value_the_documents_still_state_protects_nothing():
    """A mask whose value the next paragraph repeats has removed nothing to protect."""
    public = [*PUBLIC, "Ratings fall by 15 each time."]
    assert requirements.protected_values(MASK, public) == set()
    assert requirements.covers_of("Reduce the rating by 15.", [MASK], public) == []


# --- the schema ------------------------------------------------------------------------

def _item(**fields):
    base = {"id": "N1", "title": "the rating reduction",
            "text": "Reduce the rating of the named player."}
    return requirements.Requirement(**{**base, **fields})


def test_a_dirty_item_cannot_be_validated(private):
    with pytest.raises(requirements.InvalidRequirement):
        _item(text="Set v_settlement_rung to the new value.").validate(private=private)


def test_an_oversized_text_is_refused():
    with pytest.raises(requirements.InvalidRequirement):
        _item(text="x" * (requirements.TEXT_CHARS + 1)).validate()


def test_an_oversized_title_is_refused():
    with pytest.raises(requirements.InvalidRequirement):
        _item(title="x" * (requirements.TITLE_CHARS + 1)).validate()


def test_duplicate_ids_are_refused():
    with pytest.raises(requirements.InvalidRequirement):
        requirements.validate_all([_item(), _item()])


def test_covering_an_entry_that_does_not_exist_is_refused():
    with pytest.raises(requirements.InvalidRequirement):
        requirements.validate_all([_item(covers=["M9"])], oracle_ids={"M1"})


def test_the_record_round_trips():
    item = _item(covers=["M1"], anchor={"statement": "x", "span": [0, 1]})
    assert requirements.from_record(item.as_record()) == item


# --- P5, in the pipeline ---------------------------------------------------------------

@pytest.fixture(scope="module")
def built():
    config = Config.from_env()
    config.material_retries = 1
    task = singleturn.load("filtered-b1")[0]
    return config, task


def test_the_build_emits_a_clean_inventory(built, tmp_path):
    config, task = built
    outcome = pipeline.build(task, FakeClient(config), config,
                             Journal(tmp_path / "trace.jsonl"))
    assert outcome.status == "ok"
    record = outcome.record
    assert record["requirements"]
    assert record["multi_turn"]["requirements"]["status"] == "ok"

    private = requirements.private_tokens(
        task.gold_plsql, schema_text=(task.db_context or {}).get("schema_text", ""),
        public=list(record["_material_texts"].values()) + [record["multiturn_prompt"]])
    for item in record["requirements"]:
        assert requirements.lint(item["text"], private) == ""
        assert requirements.lint(item["title"], private) == ""


def test_the_anchor_never_reaches_the_item_text(built, tmp_path):
    """The one field that holds gold verbatim, and the one field no prompt may render."""
    config, task = built
    outcome = pipeline.build(task, FakeClient(config), config,
                             Journal(tmp_path / "trace.jsonl"))
    for item in outcome.record["requirements"]:
        statement = (item["anchor"] or {}).get("statement", "")
        if statement:
            assert statement not in item["text"]
            assert statement not in item["title"]


def test_one_dirty_item_does_not_cost_the_other_eleven(built, tmp_path):
    """The lint firing is the system working; losing the whole reply over it is not."""
    config, task = built

    class OneBad(FakeClient):
        def _requirements(self, prompt):
            good = FakeClient._requirements(self, prompt)["requirements"]
            good[0] = {"title": "the assignment", "derived_from": "",
                       "text": "Set v_total := v_total + 1 each time."}
            return {"requirements": good}

    outcome = pipeline.build(task, OneBad(config), config,
                             Journal(tmp_path / "trace.jsonl"))
    meta = outcome.record["multi_turn"]["requirements"]
    assert meta["status"] == "partial"
    assert meta["dropped"] == 1
    assert len(outcome.record["requirements"]) == meta["count"] >= 3
    assert all(":=" not in item["text"] for item in outcome.record["requirements"])


def test_a_task_survives_an_inventory_it_could_not_write(built, tmp_path):
    """P5 is the one stage whose failure is not the task's failure."""
    config, task = built

    class Dirty(FakeClient):
        def _requirements(self, prompt):
            return {"requirements": [{"title": "the assignment",
                                      "text": "Set v_total := v_total + 1 each time.",
                                      "derived_from": ""}]}

    outcome = pipeline.build(task, Dirty(config), config,
                             Journal(tmp_path / "trace.jsonl"))
    assert outcome.status == "ok"
    assert outcome.record["requirements"] == []
    assert outcome.record["multi_turn"]["requirements"]["status"] == "rejected"


def test_the_inventory_can_be_switched_off(built, tmp_path):
    config, task = built
    config = Config(**{**config.__dict__, "build_requirements": False})
    outcome = pipeline.build(task, FakeClient(config), config,
                             Journal(tmp_path / "trace.jsonl"))
    assert outcome.status == "ok"
    assert outcome.record["requirements"] == []
    assert outcome.record["multi_turn"]["requirements"]["status"] == "off"
