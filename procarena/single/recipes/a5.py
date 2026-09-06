"""A5 -- Orchestration / Composition.

Nothing is generated: the components are *environment*, not derived material, so they come
straight off the record and `Task.preamble` already creates them before every trace.

The identity check is that the gold still composes.  S1 was free to rewrite the procedure
and could in principle have inlined a component away; a gold that no longer calls one is
no longer an orchestration, and shipping it as A5 would be shipping A1.

A5 is also the only sub-scenario whose grading needs anything beyond EX, because EX cannot
tell `CALL sp_part1(...)` from an inlined copy of its body.  One search of the candidate
for each component name closes that, and by design nothing more is added.
"""

from __future__ import annotations

import re

from ...common.config import Config
from ...common.journal import Journal
from ...common.llm import Client
from ..basetasks import BaseTask
from ..materials import Built, Contract, Material

CONTRACT = Contract(
    register="set of existing procedures",
    keeps="""- The composition requirement, as an outcome: which components take part and what the
  run has to achieve with them. **Not** the call order and **not** which arguments each
  component is given -- the components are attached with their own signatures, and
  working out how they fit together is the task.
- The procedure's name and argument list exactly as given above. The argument
  names in it are placeholders: refer to arguments by position, and say what each is for.
- That the components already exist in the database and must be called, not reimplemented
  or modified.""",
    # A5 must say which component runs with which arguments; naming them is the task,
    # not a leak.  Measured, never enforced.
    enforce_vocabulary=False,
    drops="""- What the components do internally, and any effect they have on tables. Their
  source is attached; describing it in the prompt makes the attachment decorative.
- The order the components are called in, and the arguments each one receives. Both are
  recoverable: the component signatures are attached and the schema says what the values
  mean. Spelling them out was A5's whole remaining leak.""",
)


def _components(base: BaseTask) -> list[tuple[str, str]]:
    found = []
    for key in ("plsql1", "plsql2", "plsql3"):
        source = str(base.record.get(key) or "").strip()
        if not source:
            continue
        match = re.search(r"\bPROCEDURE\s+\"?([\w$#]+)\"?", source, re.I)
        found.append((match.group(1) if match else key, source))
    return found


def _variant(base: BaseTask) -> str:
    declared = str(base.record.get("variant") or "").strip()
    if declared:
        return declared
    return "compose" if _components(base) else "builtin"


def applicable(base: BaseTask, config: Config) -> str | None:
    variant = _variant(base)
    if variant == "compose" and not _components(base):
        return "components_orphaned"
    if variant == "builtin" and not (base.record.get("builtin_functions") or []):
        return "components_orphaned"
    return None


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    variant = _variant(base)

    if variant == "builtin":
        signatures = [str(item) for item in base.record.get("builtin_functions") or []]
        document = ("# Built-in functions you may rely on\n\n"
                    + "\n".join(f"- `{item}`" for item in signatures) + "\n")
        return Built(
            materials=[Material("builtins.md", "built-in function signatures", document)],
            identity={"check": "components_present", "passed": True,
                      "variant": "builtin", "components": len(signatures)},
            facts={"variant": "builtin", "components": []},
        )

    components = _components(base)
    names = [name for name, _ in components]
    body = base.modified_plsql
    absent = [name for name in names
              if not re.search(rf"\bCALL\s+\"?{re.escape(name)}\"?", body, re.I)]
    if absent:
        return Built.drop("components_orphaned",
                          "the enhanced gold no longer calls: " + ", ".join(absent))
    journal.event("t2_identity", check="components_present", passed=True,
                  components=names)

    document = ("-- These procedures already exist in the database. Call them.\n"
                "-- Do not recreate them, and do not change them.\n\n"
                + "\n\n".join(source for _, source in components) + "\n")
    return Built(
        materials=[Material("components.sql", "existing component procedures", document)],
        identity={"check": "components_present", "passed": True, "variant": "compose",
                  "components": names},
        grading={"submission": "procedure", "checks": ["ex", "component_usage"],
                 "components": names},
        facts={"variant": "compose", "components": names},
    )
