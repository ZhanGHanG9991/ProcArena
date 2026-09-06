"""C2 -- Cross-Dialect Migration.

The corpus's own `oracle_plsql` is unusable here: it was translated from the *original*
gold, and S1 replaced it (design 1.1).  So the source-dialect procedure is translated
afresh from `modified_plsql`.

The identity check has two tiers, and the second is the one that decides the record:

1. the source compiles in its own dialect -- needs the counterpart server, with the same
   databases loaded, so it is opt-in (`--c2-compile-source`);
2. an **executable round trip** -- an independent call translates the source back to the
   target dialect, and the result must pass EX against the gold on the grading calls.
   That answers "is the translation faithful?" with the database rather than with a model,
   and it never has to compare state across two dialects.
"""

from __future__ import annotations

from ...common import ex
from ...common.config import DATABASES, Config
from ...common.dialect import DIALECT_NAMES
from ...common.journal import Journal
from ...common.llm import Client
from .. import prompts
from ...common.ask import text as ask_text
from ..basetasks import BaseTask
from ..materials import Built, Contract, Material

CONTRACT = Contract(
    register="source procedure",
    keeps="""- The procedure's name and argument list exactly as given above. The argument
  names in it are placeholders: refer to arguments by position, and say what each is for.
- The target dialect, named explicitly.
- The equivalence requirements: same final table state under the same data, same control
  flow, same null and edge-case behaviour, no behaviour the source does not have.""",
    drops="""- Almost all behavioural detail. The attached source carries it, and restating
  what it does turns a migration task into a synthesis task with a decorative attachment.""",
)

OTHER = {"postgres": "oracle", "oracle": "postgres"}
SUFFIX = {"postgres": "postgres", "oracle": "oracle"}


def counterpart(base: BaseTask) -> str:
    return OTHER[base.dialect]


def applicable(base: BaseTask, config: Config) -> str | None:
    source = counterpart(base)
    path = DATABASES / f"{source}_databases" / f"{base.database}.sql"
    if not path.is_file():
        return "counterpart_db_missing"
    return None


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    source_dialect = counterpart(base)

    procedure = ask_text(
        client, journal,
        prompts.T1_C2_TRANSLATE.format(
            source_dialect=DIALECT_NAMES[base.dialect],
            target_dialect=DIALECT_NAMES[source_dialect],
            procedure=base.modified_plsql, schema=base.schema_text,
            notes=prompts.DIALECT_NOTES[source_dialect] + "\n",
            JSON=prompts._JSON),
        "procedure", stage="t1", label="t1.c2.translate", effort=config.t1_effort)

    identity = {"check": "roundtrip", "passed": False,
                "source_dialect": source_dialect, "source_compiled": None}

    if config.c2_compile_source:
        from ...common.db import backend

        driver = backend(source_dialect)
        # Reachability first, and separately. A driver reports an unreachable server the
        # same way it reports a rejected procedure -- as a failed create -- so without
        # this the whole sub-scenario would drop as `source_does_not_compile` when what
        # actually happened is that nobody started the counterpart database.
        try:
            driver.preflight(base.database)
        except (Exception, SystemExit) as error:  # noqa: BLE001
            journal.event("t2_skip", check="source_compiles",
                          reason=f"{type(error).__name__}: {str(error)[:300]}")
            identity["source_compiled"] = "unavailable"
        else:
            trace = driver.trace(base.database, [], procedure, [],
                                 statement_timeout_ms=config.statement_timeout_ms)
            identity["source_compiled"] = bool(trace.ok)
            journal.event("t2_identity", check="source_compiles", passed=bool(trace.ok),
                          reason=(trace.create_error or "")[:400])
            if not trace.ok:
                return Built.drop("source_does_not_compile", trace.create_error or "")

    if not config.c2_roundtrip:
        identity["passed"] = True
        identity["check"] = "translated_only"
        return _built(base, procedure, source_dialect, identity, "")

    back = ask_text(
        client, journal,
        prompts.T1_C2_TRANSLATE.format(
            source_dialect=DIALECT_NAMES[source_dialect],
            target_dialect=DIALECT_NAMES[base.dialect],
            procedure=procedure, schema=base.schema_text,
            notes=prompts.DIALECT_NOTES[base.dialect] + "\n",
            JSON=prompts._JSON),
        "procedure", stage="t1", label="t1.c2.roundtrip", effort=config.t1_effort)

    result = ex.evaluate(base.task, base.modified_plsql, back, base.calls,
                         statement_timeout_ms=config.statement_timeout_ms)
    journal.event("t2_identity", check="roundtrip", passed=result.correct,
                  reason=result.reason)
    if not result.correct:
        return Built.drop("roundtrip_failed", result.reason)

    identity["passed"] = True
    return _built(base, procedure, source_dialect, identity, back)


def _built(base: BaseTask, procedure: str, source_dialect: str, identity: dict,
           back: str) -> Built:
    return Built(
        materials=[Material(f"source_{SUFFIX[source_dialect]}.sql",
                            f"{DIALECT_NAMES[source_dialect]} source procedure",
                            procedure.strip() + "\n")],
        identity=identity,
        hidden={"roundtrip_procedure": back} if back else {},
        facts={"source_dialect": DIALECT_NAMES[source_dialect],
               "target_dialect": DIALECT_NAMES[base.dialect]},
    )
