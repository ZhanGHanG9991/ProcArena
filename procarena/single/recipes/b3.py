"""B3 -- Debugging / Fixing.

The exception to subtraction: the prompt is `wellrounded_prompt`, unchanged, because
debugging without the intended behaviour is grading a guess about intent rather than a fix.

Which creates B3's real problem and its answer.  A complete prompt plus a whole-procedure
submission means the shortest path to a correct answer is to ignore the buggy code and
write the procedure from the specification -- B3 would be A1 with a distracting
attachment.  So the submission is a **structured diff** against `buggy_procedure.sql`
(see `single/diff.py`), which forces the defects to be located.

Nothing here trusts the mutation engine.  A syntax draw is kept only if the server refuses
to create it, and a semantic draw only if it actually diverges from the gold under EX on
the real call suite; anything else is redrawn.  One consequence worth naming rather than
discovering: the server reports only the *first* syntax error it hits, so `error.txt`
names one of the four and the rest have to be found by reading, and semantic defects never
appear in it at all.
"""

from __future__ import annotations

import random

from ...common.config import Config
from ...common.db import backend
from ...common.journal import Journal
from ...common.llm import Client
from .. import diff, mutate
from ..basetasks import BaseTask
from ..carve import parameters
from ..materials import Built, Contract, Material

# B3 subtracts nothing, so the prompt writer never runs.
SKIP_T3 = True

CONTRACT = Contract(
    register="defective procedure",
    keeps="(the well-rounded prompt is used unchanged)",
    drops="(nothing)",
)


def _counts(config: Config) -> tuple[int, int]:
    syntax, _, semantic = config.b3_mutations.partition(":")
    return int(syntax), int(semantic or 0)


def applicable(base: BaseTask, config: Config) -> str | None:
    return None if base.calls else "no_grading_calls"


def _diverging_tables(gold_trace, buggy_trace) -> tuple[int, list[str]]:
    for index, (left, right) in enumerate(zip(gold_trace.outcomes,
                                              buggy_trace.outcomes), 1):
        if left.state == right.state:
            continue
        tables = sorted(name for name, digest in left.tables.items()
                        if right.tables.get(name) != digest)
        return index, tables
    return 0, []


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    gold = base.modified_plsql
    driver = backend(base.dialect)
    syntax_count, semantic_count = _counts(config)
    params = parameters(gold)

    gold_trace = driver.trace(base.database, base.preamble, gold, base.calls,
                              statement_timeout_ms=config.statement_timeout_ms)
    if not gold_trace.ok:
        return Built.drop("gold_did_not_create", gold_trace.create_error or "")

    # --- semantic draw: must create, must diverge -------------------------------------
    semantic = None
    call_index, tables = 0, []
    for attempt in range(1, config.b3_draw_attempts + 1):
        draw = mutate.draw(gold, "semantic", semantic_count,
                           random.Random(f"{base.task_id}:sem:{attempt}"), params)
        if not draw.mutations:
            break
        trace = driver.trace(base.database, base.preamble, draw.text, base.calls,
                             statement_timeout_ms=config.statement_timeout_ms)
        if not trace.ok:
            journal.event("t2_redraw", family="semantic", attempt=attempt,
                          reason="did not create")
            continue
        call_index, tables = _diverging_tables(gold_trace, trace)
        if not call_index:
            journal.event("t2_redraw", family="semantic", attempt=attempt,
                          reason="no divergence on any call")
            continue
        semantic = draw
        break

    if semantic is None and semantic_count:
        return Built.drop("defect_not_reproduced",
                          f"no semantic draw diverged from the gold in "
                          f"{config.b3_draw_attempts} attempts")

    staged = semantic.text if semantic else gold
    semantic_mutations = semantic.mutations if semantic else []

    # --- syntax draw: must fail to create ---------------------------------------------
    syntax = None
    diagnostic = ""
    for attempt in range(1, config.b3_draw_attempts + 1):
        draw = mutate.draw(staged, "syntax", syntax_count,
                           random.Random(f"{base.task_id}:syn:{attempt}"))
        if not draw.mutations:
            break
        trace = driver.trace(base.database, base.preamble, draw.text, [],
                             statement_timeout_ms=config.statement_timeout_ms)
        if trace.ok:
            journal.event("t2_redraw", family="syntax", attempt=attempt,
                          reason="the server created it anyway")
            continue
        syntax = draw
        diagnostic = trace.create_error or ""
        break

    if syntax is None and syntax_count:
        return Built.drop("defect_not_reproduced",
                          f"no syntax draw was rejected by the server in "
                          f"{config.b3_draw_attempts} attempts")

    buggy = syntax.text if syntax else staged
    syntax_mutations = syntax.mutations if syntax else []

    # --- identity ---------------------------------------------------------------------
    restored = mutate.unmutate(buggy, syntax_mutations)
    restored = mutate.unmutate(restored, semantic_mutations)
    if restored != gold:
        return Built.drop("identity_mismatch",
                          "un-mutating the buggy procedure did not reproduce the gold")
    journal.event("t2_identity", check="unmutate", passed=True,
                  syntax=len(syntax_mutations), semantic=len(semantic_mutations),
                  diverges_at_call=call_index)

    # --- materials --------------------------------------------------------------------
    materials = [Material("buggy_procedure.sql", "defective procedure", buggy)]
    if diagnostic:
        materials.append(Material("error.txt", "server diagnostic",
                                  diagnostic.rstrip() + "\n"))
    if call_index:
        materials.append(Material("observed_behaviour.md", "bug report", _report(
            base, call_index, tables, bool(diagnostic))))

    reference = diff.make(buggy, gold)
    check = diff.apply(buggy, reference)
    if not check.ok or check.text != gold:
        return Built.drop("identity_mismatch",
                          f"the reference diff does not apply cleanly: {check.error}")

    return Built(
        materials=materials,
        identity={"check": "unmutate", "passed": True,
                  "syntax_mutations": len(syntax_mutations),
                  "semantic_mutations": len(semantic_mutations),
                  "create_rejected": bool(diagnostic),
                  "diverges_at_call": call_index},
        hidden={"mutations": [vars(item) for item in
                              semantic_mutations + syntax_mutations],
                "reference_diff": reference},
        grading={"submission": "diff", "checks": ["ex"], "against": "buggy_procedure.sql"},
        facts={"diverging_tables": tables},
    )


def _report(base: BaseTask, call_index: int, tables: list[str], had_syntax: bool) -> str:
    lines = ["# Reported behaviour", ""]
    if had_syntax:
        lines += ["The procedure does not compile. Once the compilation errors are "
                  "fixed, it still behaves incorrectly, as follows.", ""]
    lines += [
        f"Running the calls below in order against a fresh database, the data is wrong "
        f"from call {call_index} onwards:", "",
        "```sql",
        *base.calls[:call_index],
        "```", "",
        "After that call the following table(s) do not hold what they should:", "",
        *([f"- {table}" for table in tables]
          or ["- (no single table could be identified)"]),
        "",
    ]
    if call_index > 1:
        lines.append("Earlier calls leave the database in the expected state.")
    return "\n".join(lines) + "\n"
