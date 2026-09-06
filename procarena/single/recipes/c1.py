"""C1 -- SQL-to-Procedural Wrapping.

The task is to parameterise an existing SQL core and wrap it into a complete procedure.
The first version accepts only tasks with **observable database writes**: a read-only
SELECT has nothing for EX to compare, and it stays out of scope until scoring supports
return values, OUT parameters or result sets.

Two material files, and the second is the interesting one.  An unordered constant pool
turns the mapping into a guessing game, which is not what this sub-scenario tests, so each
constant is given a semantic name *and* its value:

    PASS_THRESHOLD: passing score, value = 60

Slots are keyed **by occurrence, not by value**.  The literal `1` is routinely an
increment in one statement and an identifier compared against in the next, and a
per-value rule has to reject the whole record because no single name fits -- measured, it
rejected two of three C1 base tasks.  Per occurrence each site gets the name its role
deserves, and the constraint that actually matters is preserved: a name resolves to
exactly one value, so substituting the bindings back is still unambiguous.  What is given
up is value-to-name injectivity, which nothing depended on.

The identity check is character-level reconstruction, normalising line endings and nothing
else.  A statement-inventory comparison would pass a core whose predicates or order had
drifted, which is exactly the failure it needs to catch.
"""

from __future__ import annotations

import re

from ...common.config import Config
from ...common.journal import Journal
from ...common.llm import Client
from ...common.plsql import complexity
from .. import prompts
from ...common.ask import ask
from ..basetasks import BaseTask
from ..carve import (Span, body_span, literal_spans, normalize, parameter_spans,
                     parameters, replace, substitute)
from ..materials import Built, Contract, Material

CONTRACT = Contract(
    register="SQL core",
    keeps="""- The exact procedure signature.
- The mapping from each `<argN>` placeholder to the parameter at that position. Write it
  as one line per placeholder, each line exactly `<argN> -> parameter_name`, with no
  backticks, no bullet marker and nothing else on the line.
- The target dialect.
- The wrapping requirements: the procedure name, the language, that it returns no result
  set, and how errors are to behave.""",
    # C1's prompt carries the `<argN>` -> parameter mapping, which is interface
    # information the task cannot be solved without -- and `multi/profiles/c1.py` parses
    # those lines as one of its two masking sites, so they cannot simply go.  Measured,
    # never enforced.
    enforce_vocabulary=False,
    drops="""- The step-by-step operations and the control flow. `core.sql` carries them.
- Every business constant and its value. `constants.md` carries them.""",
)

_NAME = re.compile(r"^[A-Z][A-Z0-9_]*$")


def _carve(base: BaseTask):
    """(body, param spans, literal spans by value) over the gold's body."""
    sql = base.modified_plsql
    body = body_span(sql)
    names = parameters(sql)
    params = parameter_spans(sql, body, names)
    literals = literal_spans(sql, body)
    taken = list(params)
    kept = [span for span in literals
            if not any(span.overlaps(other) for other in taken)]
    return body, names, params, kept


def _context(sql: str, body, span, window: int = 70) -> str:
    """The literal shown where it sits, so a role can be read off the site."""
    left = sql[max(body.start, span.start - window):span.start]
    right = sql[span.end:min(body.end, span.end + window // 2)]
    return " ".join(f"...{left}<<{span.text(sql)}>>{right}...".split())


def applicable(base: BaseTask, config: Config) -> str | None:
    if complexity(base.modified_plsql).get("writes", 0) < 1:
        return "no_observable_writes"
    sql = base.modified_plsql
    if "<arg" in sql or "{" in sql:
        return "placeholder_collision"
    try:
        body, names, params, literals = _carve(base)
    except ValueError as error:
        return f"unparseable_body:{error}"
    if not names:
        return "unparseable_signature"
    if not literals and not params:
        return "nothing_to_parameterise"
    for index, span in enumerate(params + literals):
        for other in (params + literals)[index + 1:]:
            if span.overlaps(other):
                return "placeholder_overlap"
    return None


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    sql = base.modified_plsql
    body, names, params, literals = _carve(base)
    lookup = {name.lower(): position for position, name in enumerate(names, 1)}

    listing = "\n".join(
        f"{index}. value {span.text(sql)}\n   at: {_context(sql, body, span)}"
        for index, span in enumerate(literals, 1))

    named: dict[int, str] = {}
    descriptions: dict[str, str] = {}
    if literals:
        feedback = ""
        for attempt in range(1, config.material_retries + 2):
            parsed = ask(
                client, journal,
                prompts.T1_C1_CONSTANTS.format(
                    dialect=prompts.DIALECT_NAMES[base.dialect],
                    core=sql[body.start:body.end], constants=listing,
                    wellrounded_prompt=base.wellrounded_prompt,
                    feedback=feedback, JSON=prompts._JSON),
                ("constants",), stage="t1", label=f"t1.c1.constants.{attempt}",
                effort=config.t1_effort, attempt=attempt)

            for entry in parsed.data.get("constants") or []:
                if not isinstance(entry, dict):
                    continue
                try:
                    index = int(entry.get("occurrence"))
                except (TypeError, ValueError):
                    continue
                name = str(entry.get("name", "")).strip().upper()
                if 1 <= index <= len(literals) and _NAME.match(name):
                    named[index] = name
                    descriptions[name] = str(entry.get("description", "")).strip()

            gaps = [index for index in range(1, len(literals) + 1) if index not in named]
            journal.event("t1_constants", attempt=attempt, named=len(named),
                          occurrences=len(literals), unnamed=gaps[:8])
            if not gaps:
                break
            feedback = prompts.T1_C1_FEEDBACK.format(
                missing="\n".join(f"- occurrence {index}: value "
                                  f"{literals[index - 1].text(sql)}" for index in gaps))

        if gaps:
            return Built.drop("constant_naming_incomplete",
                              f"{len(gaps)} constant occurrence(s) were left unnamed "
                              f"after {config.material_retries + 1} attempt(s)")

        # The one constraint per-occurrence naming still has to satisfy: a name has to
        # resolve back to a single value, or substitution is not a function.
        by_name: dict[str, set] = {}
        for index, name in named.items():
            by_name.setdefault(name, set()).add(literals[index - 1].text(sql))
        clashing = {name: values for name, values in by_name.items() if len(values) > 1}
        if clashing:
            detail = "; ".join(f"{name} -> {sorted(values)}"
                               for name, values in list(clashing.items())[:4])
            return Built.drop("ambiguous_constant_role",
                              f"{len(clashing)} name(s) were given to more than one "
                              f"value: {detail}")

    replacements: list[tuple[Span, str]] = []
    bindings: dict[str, str] = {}
    for span in params:
        placeholder = f"<arg{lookup[span.kind.lower()]}>"
        replacements.append((span, placeholder))
        bindings[placeholder] = span.kind
    for index, span in enumerate(literals, 1):
        placeholder = "{" + named[index] + "}"
        replacements.append((span, placeholder))
        bindings[placeholder] = span.text(sql)

    core = replace(sql, replacements)[body.start:]
    core = core[:len(core) - (len(sql) - body.end)].strip() + "\n"

    expected = normalize(sql[body.start:body.end]).strip() + "\n"
    if normalize(substitute(core, bindings)) != expected:
        return Built.drop("identity_mismatch",
                          "substituting the bindings back did not reproduce the body")
    journal.event("t2_identity", check="substitute", passed=True,
                  args=len(lookup), occurrences=len(literals),
                  constants=len({name for name in named.values()}))

    dictionary = ["# Constants", ""]
    for name in sorted({name for name in named.values()}):
        value = next(literals[index - 1].text(sql)
                     for index, other in named.items() if other == name)
        detail = descriptions.get(name, "")
        dictionary.append(f"- `{{{name}}}`: {detail or 'constant'}, value = {value}")
    # No `<argN>` section: the contract puts the argument mapping in the *prompt*, and a
    # material file that half-repeats it is the duplication rule 1 exists to prevent.

    return Built(
        materials=[Material("core.sql", "SQL core", core),
                   Material("constants.md", "constant dictionary",
                            "\n".join(dictionary) + "\n")],
        identity={"check": "substitute", "passed": True, "args": len(lookup),
                  "occurrences": len(literals),
                  "constants": len({name for name in named.values()})},
        hidden={"bindings": bindings},
        facts={"arguments": {f"<arg{position}>": name
                             for position, name in enumerate(names, 1)}},
    )
