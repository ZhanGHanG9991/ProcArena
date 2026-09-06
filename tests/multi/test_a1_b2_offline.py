"""A1 and B2 through the whole multi-turn pipeline, offline, on fabricated single-turn tasks.

`test_pipeline.py` covers whatever `st04` holds, which predates both scenarios; until a
single-turn run with them is committed, this is what exercises their profiles end to end --
segmentation of a framed A1 prompt, `spec_blocks` over a real well-rounded prompt, the
shared elision on B2's procedure, the contradiction site in a ticket -- against the same
fake model and the same reversion checks.
"""

from __future__ import annotations


from procarena.common import edits as edit_ops
from procarena.common.config import Config
from procarena.common.journal import Journal
from procarena.multi import pipeline, singleturn, tier
from tests.multi.fake import FakeClient

SLOW = '''CREATE OR REPLACE PROCEDURE sp(para_id integer, para_bonus integer) LANGUAGE plpgsql AS $$
DECLARE
    r RECORD;
    n integer;
BEGIN
    FOR r IN SELECT "StuID" FROM "Student" WHERE "StuID" < para_id LOOP
        SELECT count(*) INTO n FROM "Student" WHERE "Age" > 20;
        IF n > 0 THEN
            UPDATE "Student" SET "Age" = "Age" + para_bonus WHERE "StuID" = r."StuID";
        END IF;
    END LOOP;
    FOR r IN SELECT "ResID" FROM "Restaurant" LOOP
        UPDATE "Restaurant" SET "Rating" = "Rating" - 15 WHERE "ResID" = r."ResID" AND "Rating" > 200;
    END LOOP;
END;
$$;
'''

TICKET = """The attached procedure `current_procedure.sql` is functionally correct and is the \
specification of the required behaviour. It has become far too slow on production data \
volumes: the nightly run now takes hours.

Rewrite it so that it does exactly the same thing with less database work. For every \
input the final database state must be identical to what the attached procedure produces. \
The procedure is named `sp` and its parameter list is exactly \
`sp(para_id integer, para_bonus integer)`; do not change it.

Return the complete stored procedure, and nothing else.
"""


# A1's request, in the register T3 now writes it in: business vocabulary, every value
# kept, arguments by position, and the two things multi-turn freezes -- the `sp(...)` list
# and the submission sentence.  Written out rather than framed from a base run, because
# A1 no longer has a `frame`, and because a fixed string is what the other tasks here use.
A1_REQUEST = """We need a procedure that tidies up student records ahead of the new term.

When the first argument is below 10, every student whose id is below it should be marked INACTIVE, and any restaurant type numbered below the third argument should have its description reset to DEFAULT. Above that, only students whose sex matches the second argument are touched, and each of them gets a year older. Ratings above 200 come down by 15 in either case.

The procedure is named `sp` and takes exactly `sp(arg1 integer, arg2 text, arg3 integer)`; do not change it.

Return the complete stored procedure, and nothing else.
"""


def _a1_task():
    return singleturn.SingleTurnTask(
        task_id="postgres_a1_test", scenario="a1", dialect="postgres",
        prompt=A1_REQUEST,
        materials={}, kinds={}, db_context={}, grading={"submission": "procedure",
                                                        "checks": ["ex"]},
        gold_plsql=GOLD_A1, calls=["CALL sp(5, 'M', 2);"], identity={},
        single_run="test")


GOLD_A1 = ('CREATE OR REPLACE PROCEDURE sp(para_StuID integer, para_Sex text, '
           'para_ResTypeID integer) LANGUAGE plpgsql AS $$ BEGIN '
           'UPDATE "Student" SET "Sex" = \'INACTIVE\' WHERE "StuID" < para_StuID; '
           'END; $$;')


def _b2_task():
    return singleturn.SingleTurnTask(
        task_id="postgres_b2_test", scenario="b2", dialect="postgres", prompt=TICKET,
        materials={"current_procedure.sql": SLOW},
        kinds={"current_procedure.sql": "current procedure (correct but slow)"},
        db_context={}, grading={"submission": "procedure", "checks": ["ex", "performance"],
                                "performance": {"baseline_plsql": SLOW}},
        gold_plsql=SLOW, calls=["CALL sp(10, 1);"], identity={}, single_run="test")


def _build(task, tmp_path):
    config = Config.from_env()
    config.material_retries = 1
    return config, pipeline.build(task, FakeClient(config), config,
                                  Journal(tmp_path / f"{task.task_id}.jsonl"))


def _reverts(task, record):
    texts = {"prompt": record["multiturn_prompt"], **record["_material_texts"]}
    for layer in reversed(record["_edit_log"]):
        for name in list(texts):
            items = tier._edits_of(layer, name)
            if items:
                texts[name] = edit_ops.revert(texts[name], items)
    assert texts.pop("prompt") == task.prompt
    for name, text in texts.items():
        assert text == task.materials[name], name


def test_a1_perturbs_the_framed_prompt_and_reverts(tmp_path):
    task = _a1_task()
    _, outcome = _build(task, tmp_path)
    assert outcome.ok, (outcome.status, outcome.detail)
    record = outcome.record
    assert record["multiturn_prompt"] != task.prompt
    assert record["multi_turn"]["applied"]["jargon"] >= 1
    assert record["multi_turn"]["applied"]["mask"] >= 1
    assert record["multi_turn"]["applied"]["contradiction"] == 1
    # The two frozen spans -- the parameter list and the submission sentence -- survived
    # verbatim.  Not "are still the last line": an operator may append after them, and
    # what design 2.4 promises is that they are never *edited*.
    assert "sp(arg1 integer, arg2 text, arg3 integer)" in record["multiturn_prompt"]
    assert ("Return the complete stored procedure, and nothing else."
            in record["multiturn_prompt"])
    _reverts(task, record)


def test_a1_units_never_include_the_parameter_statement():
    from procarena.multi import profiles

    task = _a1_task()
    profile = profiles.profile("a1")
    loaded = pipeline.load_surfaces(task, profile)
    units = pipeline.extract_units(loaded, profile, task)["prompt"]
    assert len(units) >= 4
    # The signature is frozen, so no unit may contain the parameter list -- and under the
    # new register there are no `para_` names in the request to find in the first place.
    for unit in units:
        assert "sp(arg1" not in unit.text(loaded["prompt"]), unit.label
        assert "para_" not in unit.text(loaded["prompt"]), unit.label


def test_b2_elides_a_region_and_contradicts_the_ticket(tmp_path):
    from procarena.multi.profiles.elision import ELISION

    task = _b2_task()
    _, outcome = _build(task, tmp_path)
    assert outcome.ok, (outcome.status, outcome.detail)
    record = outcome.record
    slow = record["_material_texts"]["current_procedure.sql"]
    assert slow.count(ELISION) == 1
    # No schema_text in this fabricated task, so an E draw always falls back to C.
    assert record["multi_turn"]["applied"] == {
        "jargon": 0, "commonsense": 0, "reasoning": 0, "mask": 1,
        "contradiction": 1, "env_contradiction": 0}
    masks = [entry for entry in record["oracle"] if entry["op"] == "mask"]
    assert masks and masks[0]["answer"].strip() in SLOW
    assert record["multiturn_prompt"] != TICKET
    assert record["grading"]["performance"]["baseline_plsql"] == SLOW   # untouched
    _reverts(task, record)
