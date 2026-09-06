"""A4 -- Template Instantiation.

Structure stays, semantics go.  The template is carved out of `modified_plsql`, so the
cursors, the loop shape and the statement order survive exactly as the gold has them --
which matters, because the well-rounded prompt renders an explicit `CURSOR`/`OPEN`/`FETCH`
loop as "iterate over every row" (review 4), and a template carved from the prompt would
have lost the very thing it exists to carry.

The identity check is total: putting the bindings back must reproduce the gold character
for character.  A slot policy that got a span boundary wrong therefore cannot ship.
"""

from __future__ import annotations

from ...common.config import Config
from ...common.journal import Journal
from ...common.llm import Client
from .. import prompts
from ...common.ask import text as ask_text
from ..basetasks import BaseTask
from ..carve import body_span, expression_slots, replace, substitute
from ..materials import Built, Contract, Material

CONTRACT = Contract(
    register="template",
    keeps="""- What the procedure is for, in one or two sentences, in business terms.
- The procedure's name and argument list exactly as given above. The argument
  names in it are placeholders: refer to arguments by position, and say what each is for.
- That the template must be filled in without altering its structure: no statement may be
  added, removed or reordered, and the code outside the slots stays exactly as it is.
- That the slot dictionary defines every slot.""",
    drops="""- The control structure and the order of operations. The template carries both.
- What any individual slot must contain. The slot dictionary is the only place that is
  written, and repeating any of it in the prompt defeats the exercise.""",
)


def _slots(base: BaseTask, config: Config):
    """The spans A4 blanks: expressions, and -- when asked -- the assignment targets too.

    Widening the policy is A4's one honest difficulty knob, and it is the same shape as
    B3's mutation count: nothing is *withheld* (the dictionary still describes every slot,
    values included), there is simply more to fill in.  Measured at the narrow setting A4
    sat at 100% through a colloquial register and a slot dictionary stripped of its
    mechanics, because the template around each blank narrows it to almost one answer.
    More blanks per template is the only thing that changes that without taking a value
    away from the developer.

    Two widenings were tried.  *Literals* were not worth a flag: nearly every constant is
    already inside an expression span, so the policy gained 0.3 slots per template
    (7.0 -> 7.3) and EX did not move.  *Targets* -- the column each assignment writes to --
    are the fourth kind the design names and were simply never implemented; UPDATE/SET is
    what these golds are made of (366 assignments across 66 rounds=6 golds against 35
    INSERTs), so blanking the column roughly doubles the slots.
    """
    body = body_span(base.modified_plsql)
    spans = list(expression_slots(base.modified_plsql, body,
                                  targets=config.a4_target_slots))
    return body, spans


def applicable(base: BaseTask, config: Config) -> str | None:
    if "{SLOT_" in base.modified_plsql:
        return "placeholder_collision"
    try:
        body, slots = _slots(base, config)
    except ValueError as error:
        return f"unparseable_body:{error}"
    if not slots:
        return "no_slots"
    share = sum(span.end - span.start for span in slots) / max(1, body.end - body.start)
    if share > config.a4_max_slot_share:
        return "slot_share_too_high"
    return None


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    sql = base.modified_plsql
    body, slots = _slots(base, config)

    names = [f"{{SLOT_{index}}}" for index in range(1, len(slots) + 1)]
    bindings = {name: span.text(sql) for name, span in zip(names, slots)}
    kinds = {name: span.kind for name, span in zip(names, slots)}
    template = replace(sql, list(zip(slots, names)))

    if substitute(template, bindings) != sql:
        return Built.drop("identity_mismatch",
                          "substituting the bindings back did not reproduce the gold")
    journal.event("t2_identity", check="substitute", passed=True, slots=len(slots))

    dictionary = ask_text(
        client, journal,
        prompts.T1_A4_SLOTS.format(
            dialect=prompts.DIALECT_NAMES[base.dialect], template=template,
            bindings="\n".join(f"{name}  [{kinds[name]}]  {bindings[name]}"
                               for name in names),
            wellrounded_prompt=base.wellrounded_prompt, schema=base.schema_text,
            kinds=", ".join(sorted(set(kinds.values()))), register_block=prompts.variant(config.prompt_variant).register,
            JSON=prompts._JSON),
        "slots", stage="t1", label="t1.a4.slots", effort=config.t1_effort)

    share = sum(span.end - span.start for span in slots) / max(1, body.end - body.start)
    return Built(
        materials=[Material("template.sql", "template", template),
                   Material("slots.md", "slot dictionary", dictionary)],
        identity={"check": "substitute", "passed": True, "slots": len(slots),
                  "slot_share": round(share, 3)},
        hidden={"bindings": bindings, "slot_kinds": kinds},
    )
