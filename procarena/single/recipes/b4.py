"""B4 -- Completion / Continuation.

A hole is a contiguous run of *sibling* statements, which is why `carve.regions` offers
every statement-list level rather than only the outer block: a procedure whose body is one
big `IF` has exactly one top-level statement and thirty-one siblings one level down, and
cutting the only top-level statement would be cutting the whole procedure.

Two things carry the hole's requirement, and that is deliberate: the TODO comment is a
vague in-file landmark, and the prompt is the precise specification.  B4 is the one
sub-scenario where a detail belongs in the prompt rather than in the material.
"""

from __future__ import annotations

import random
import re

from ...common.config import Config
from ...common.journal import Journal
from ...common.llm import Client
from .. import prompts
from ...common.ask import text as ask_text
from ..basetasks import BaseTask
from ..carve import Span, regions, statements
from ..materials import Built, Contract, Material

CONTRACT = Contract(
    register="incomplete procedure",
    keeps="""- What the missing block has to achieve, and every value it needs -- thresholds,
  literals, the conditions that decide which rows it touches. Those cannot be recovered
  from anywhere, so they stay.
- **Not** a step list. Say what must be true where the hole is, not which statements to
  write in which order: the code on both sides of the hole is attached, and reading how
  the block has to fit between them is the task.
- The procedure's name and argument list exactly as given above. The argument
  names in it are placeholders: refer to arguments by position, and say what each is for.
- That nothing outside the missing block may change.""",
    # B4 is the one scenario where the precise specification belongs in the prompt
    # rather than the material (design 4), so the hole's columns and values are stated
    # there by design.  Measured, never enforced.
    enforce_vocabulary=False,
    drops="""- The specification of everything already written. The code the developer can
  read is not something to describe back to them.
- The order of the operations inside the hole, and the shape of its control flow. B4's
  prompt is still where the hole's *behaviour* belongs (design 4) -- but behaviour is what
  must hold afterwards, not a transcript of the statements that were removed.""",
)

_CONTROL = re.compile(r"\b(?:IF|LOOP|CASE|FETCH|OPEN|WHILE|FOR)\b", re.I)
# The designed floor (design 4, B4: at least two statements and one control structure).
# `--b4-min-statements` raises it; it is never lowered below this.
MIN_STATEMENTS = 2


def _modes(config: Config) -> list[tuple[str, int]]:
    out = []
    for part in config.b4_hole_modes.split(","):
        name, _, weight = part.strip().partition(":")
        out.append((name.strip(), int(weight or 1)))
    return out


def _candidates(base: BaseTask, config: Config) -> list[tuple[str, Span, list[Span]]]:
    """Every acceptable (mode, region, run-of-statements) triple, largest region first.

    The share is bounded on both sides.  The cap is the original gate -- past it the task
    is synthesis wearing a completion's clothes.  The floor is the difficulty knob: with
    only a cap, `hole_share` ran from 0.036 to 0.60 across 96 built tasks, and a hole at
    the bottom of that range is a line to fill in from the two lines around it.  Raising
    the floor takes nothing away from the solver -- the prompt still specifies the hole in
    full (design 4, B4) -- there is just more of it to write.
    """
    sql = base.modified_plsql
    body_length = max(1, len(sql))
    minimum = max(MIN_STATEMENTS, config.b4_min_statements)
    found = []
    for region in sorted(regions(sql),
                         key=lambda span: -len(statements(sql, span))):
        siblings = statements(sql, region)
        if len(siblings) < minimum + 1:
            continue
        for size in range(len(siblings) - 1, minimum - 1, -1):
            for start in range(0, len(siblings) - size + 1):
                run = siblings[start:start + size]
                text = sql[run[0].start:run[-1].end]
                share = len(text) / body_length
                if share > config.b4_max_hole_share:
                    continue
                if share < config.b4_min_hole_share:
                    continue
                if not _CONTROL.search(text):
                    continue
                mode = "tail" if start + size == len(siblings) else "hole"
                found.append((mode, region, run))
    return found


def applicable(base: BaseTask, config: Config) -> str | None:
    try:
        if not _candidates(base, config):
            return "hole_too_small"
    except ValueError as error:
        return f"unparseable_body:{error}"
    return None


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    sql = base.modified_plsql
    candidates = _candidates(base, config)
    if not candidates:
        return Built.drop("hole_too_small", "no run of statements is large enough to cut")

    weights = dict(_modes(config))
    rng = random.Random(base.task_id)
    preferred = rng.choices(list(weights), weights=list(weights.values()))[0]
    pool = [item for item in candidates if item[0] == preferred] or candidates
    mode, _, run = pool[rng.randrange(min(len(pool), 8))]

    start, stop = run[0].start, run[-1].end
    removed = sql[start:stop]

    todo = ask_text(
        client, journal,
        prompts.T1_B4_TODO.format(
            dialect=prompts.DIALECT_NAMES[base.dialect],
            holed=sql[:start] + "-- TODO: <the missing code goes here>\n" + sql[stop:],
            removed=removed, JSON=prompts._JSON),
        "todo", stage="t1", label="t1.b4.todo", effort=config.t1_effort)

    marker = "-- TODO: " + " ".join(todo.split()) + "\n"
    incomplete = sql[:start] + marker + sql[stop:]

    if incomplete.replace(marker, removed, 1) != sql:
        return Built.drop("identity_mismatch",
                          "splicing the removed code back did not reproduce the gold")
    journal.event("t2_identity", check="splice", passed=True, mode=mode,
                  statements=len(run), chars=len(removed))

    return Built(
        materials=[Material("incomplete_procedure.sql", "incomplete procedure",
                            incomplete)],
        identity={"check": "splice", "passed": True, "mode": mode,
                  "statements": len(run),
                  "hole_share": round(len(removed) / len(sql), 3)},
        hidden={"removed_code": removed, "marker": marker, "todo": todo},
        facts={"todo": todo, "hole_mode": mode},
    )
