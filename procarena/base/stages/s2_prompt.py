"""S2 -- the well-rounded prompt (design 3).

One model call, on the production model at `high`: S2 has to describe every rule S1
invented, and a cheaper model drops what it cannot follow.  The design is explicit that
this stage is never cheaper than S1.

The stage is a plain function rather than a loop because its retry is not its own -- S3
owns the correction loop and calls back into `run` with the adjudicator's `missing` text.
"""

from __future__ import annotations

from .. import prompts
from ...common import replies
from ...common.config import Config
from ...common.corpus import Task
from ...common.journal import Journal
from ...common.llm import Client
from ...common.plsql import signature

PARSE_ATTEMPTS = 2


def run(task: Task, client: Client, config: Config, journal: Journal, *,
        modified_plsql: str, rules: list[str], missing: str = "",
        label: str = "s2") -> str:
    preamble = task.preamble
    rule_text = "\n".join(f"{n}. {rule}" for n, rule in enumerate(rules, 1)) or "(none)"
    prompt = prompts.S2.format(
        dialect=prompts.DIALECT_NAMES[task.dialect],
        database=task.database,
        schema=task.schema_text,
        modified_plsql=modified_plsql,
        preamble_block=("" if not preamble
                        else prompts.S1_PREAMBLE.format(preamble="\n\n".join(preamble))),
        original_plsql=task.plsql,
        text=task.text,
        rules=rule_text,
        feedback_block=("" if not missing
                        else prompts.S2_FEEDBACK.format(missing=missing)),
        signature_name=signature(modified_plsql).text,
    )

    last: Exception | None = None
    for attempt in range(1, PARSE_ATTEMPTS + 1):
        reply = client.complete(prompt, effort=config.s2_effort,
                                label=f"{label}.a{attempt}")
        journal.call("s2", reply, label=label, attempt=attempt,
                     regenerated=bool(missing))
        try:
            parsed = replies.parse(reply.text, ("wellrounded_prompt",))
            return replies.require(parsed, "wellrounded_prompt")
        except ValueError as error:
            last = error
            journal.event("s2_reject", attempt=attempt, reason=str(error))
    raise ValueError(f"S2 produced no readable prompt: {last}")
