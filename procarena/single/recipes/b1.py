"""B1 -- Functional Editing.

Nothing is invented.  The record and the base task together already carry a real ancestry
chain -- `input_plsql --edit--> plsql --rule 1--> round1 --rule 2--> modified_plsql` -- so
the "pre-edit procedure" is a procedure that genuinely existed and genuinely ran, not a
simplification a model was asked to imagine.

The one judgment this design trusts a model with lives here: whether the change request
covers *every* difference between the anchor and the gold.  That is prose against a code
diff and there is no mechanical check for it; design 11 item 4 records it as something to
validate empirically now that the builder exists.
"""

from __future__ import annotations

from ...common.config import Config
from ...common.db import backend
from ...common.journal import Journal
from ...common.llm import Client
from .. import leakage
from .. import prompts
from ...common.ask import text as ask_text
from ..basetasks import BaseTask
from ..materials import Built, Contract, Material

CONTRACT = Contract(
    register="change request",
    keeps="""- The framing: here is the current procedure, apply the attached change request.
- The procedure's name and argument list exactly as given above. The argument
  names in it are placeholders: refer to arguments by position, and say what each is for.  The change does not alter it.
- The output format.""",
    drops="""- The content of the change itself. `change_request.md` carries it, in full and
  only there; the prompt must not summarise, preview or restate any part of it.
- Everything the current procedure already implements.
- Any table, column or parameter spelled as the database spells it, and any phrasing that
  locates the work in the code ("before the existing delete of ..."). Both belong to a
  patch, and this is a request.""",
    notes="- Keep it short. Every detail of the work lives in the two attached files.",
)


def _anchor(base: BaseTask, config: Config) -> tuple[str, str, list[str]]:
    """The starting procedure, what it is, and the edit steps from there to the gold."""
    rules = [f"{index}. {rule}" for index, rule in enumerate(base.rules, 1)]

    if config.b1_anchor == "round1" and base.rounds:
        return (str(base.rounds[0]["modified_plsql"]), "round1",
                [f"1. {base.rules[1]}"] if len(base.rules) > 1 else rules)

    edit = str(base.record.get("edit_description") or "").strip()
    source = str(base.record.get("input_plsql") or "").strip()
    if config.b1_anchor == "input" and source and edit:
        return source, "input_plsql", [f"1. {edit}"] + [
            f"{index}. {rule}" for index, rule in enumerate(base.rules, 2)]

    return base.plsql, "plsql", rules


def applicable(base: BaseTask, config: Config) -> str | None:
    anchor, _, steps = _anchor(base, config)
    if not anchor.strip():
        return "no_anchor"
    if not steps:
        return "no_change_steps"
    if anchor.strip() == base.modified_plsql.strip():
        return "anchor_equals_gold"
    return None


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    anchor, origin, steps = _anchor(base, config)

    driver = backend(base.dialect)
    trace = driver.trace(base.database, base.preamble, anchor, [],
                         statement_timeout_ms=config.statement_timeout_ms)
    if not trace.ok:
        return Built.drop("anchor_does_not_create", trace.create_error or "")
    journal.event("t2_identity", check="anchor_runs", passed=True, origin=origin)

    # The ticket carries the whole of the work, so it is the one material the vocabulary
    # rule has to hold for -- a ticket that names `Restaurant_Type` has handed over the
    # mapping the solver was supposed to make.  Values are never checked here: they are
    # required, and `check-b1` is what verifies they survived.
    items = leakage.inventory(base)
    words = leakage.schema_words(items)
    ticket, spelled = "", []
    for attempt in range(1, config.material_retries + 2):
        ticket = ask_text(
            client, journal,
            prompts.T1_B1_CHANGE.format(
                anchor=anchor, modified_plsql=base.modified_plsql,
                steps="\n".join(steps), schema=base.schema_text,
                register_block=prompts.variant(config.prompt_variant).register,
                JSON=prompts._JSON)
            + ("" if not spelled else prompts.T1_B1_FEEDBACK.format(
                spelled=", ".join(spelled[:8]))),
            "change_request", stage="t1", label=f"t1.b1.change.{attempt}",
            effort=config.t1_effort)
        spelled = leakage.leaks(ticket, words)
        journal.event("t1_check", check="ticket_vocabulary", attempt=attempt,
                      passed=not spelled, spelled=spelled[:8])
        if not spelled:
            break

    if spelled:
        return Built.drop(
            "ticket_leaks_schema",
            "the change request names the database rather than the business: "
            + ", ".join(spelled[:8]))

    return Built(
        materials=[Material("current_procedure.sql", "current procedure", anchor),
                   Material("change_request.md", "change request", ticket)],
        identity={"check": "anchor_runs", "passed": True, "anchor": origin,
                  "steps": len(steps)},
        hidden={"anchor": anchor, "steps": steps},
        facts={"anchor_origin": origin, "inventory": items},
    )
