"""Loading the input corpus and turning it into the unit the pipeline works on.

Design 0 fixed the input at 18 files of 100 records; `scripts/extend_datasets.py` has
since grown every file to 300 (A1/B2 share one pool and stop where it runs out, A5 at 220
because `scripts/build_a5_extension.py` has to build its components rather than append
them).  Nothing here counts records, so the files are free to keep growing: a `Task` is
one record plus the two things the record does not carry -- which file it came from and
where in it, which together make the stable `task_id` that names every artefact of the
run.  Appending only, never reordering, is what keeps an old `task_id` pointing at the
record it always pointed at.

One thing worth stating because it is invisible in the design's field table: the a5
records carry `plsql1` / `plsql2`, component procedures that the gold `sp` *calls*.  They
are part of the environment, not part of the gold: S1 never touches them, and every stage
that runs `sp` has to create them first.  `Task.preamble` is that list, empty for the
other eight scenarios.
"""

from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path

from .config import DIALECTS, SCENARIOS, SOURCE_CORPUS
from .schema_text import render


@dataclass(frozen=True)
class Task:
    task_id: str
    dialect: str
    scenario: str
    index: int
    source: str          # dataset file name
    record: dict

    @property
    def text(self) -> str:
        return str(self.record.get("text") or "")

    @property
    def plsql(self) -> str:
        return str(self.record.get("plsql") or "")

    @property
    def database(self) -> str:
        return str(self.record.get("database") or "")

    @property
    def schema_text(self) -> str:
        return render(self.record.get("schema"))

    @property
    def preamble(self) -> list[str]:
        """Component procedures that must exist before `sp` can be created or called."""
        return [str(self.record[key]).strip()
                for key in ("plsql1", "plsql2", "plsql3")
                if str(self.record.get(key) or "").strip()]

    @property
    def counters(self) -> dict:
        """The corpus's own pre-existing complexity counters (design 0).

        Carried through to the emitted record untouched.  They are not what G1 gates on
        -- G1 recomputes its own seven axes over both procedures, because the corpus
        counters describe the *original* gold and nothing recomputes them per round.
        """
        keys = ("insert", "select", "update", "delete", "if", "loop", "declare",
                "table_num", "parameter")
        return {key: self.record.get(key) for key in keys if key in self.record}


def dataset_path(dialect: str, scenario: str) -> Path:
    return SOURCE_CORPUS / f"{dialect}_{scenario}_final.json"


def load(dialect: str, scenario: str) -> list[Task]:
    path = dataset_path(dialect, scenario)
    if not path.is_file():
        raise SystemExit(
            f"missing source corpus file: {path}\n"
            "`base build` reads the source corpus, which is not part of the public tree; "
            "the delivered tasks under datasets/direct and datasets/interactive need no "
            "such file.  See datasets/source/README.md.")
    records = json.loads(path.read_text(encoding="utf-8"))
    return [
        Task(task_id=f"{dialect}_{scenario}_{index:03d}", dialect=dialect,
             scenario=scenario, index=index, source=path.name, record=record)
        for index, record in enumerate(records)
    ]


def select(dialects=DIALECTS, scenarios=SCENARIOS, limit: int | None = None,
           offset: int = 0) -> list[Task]:
    """Tasks in a stable order: scenario-major, so a `limit` samples every scenario.

    Interleaving matters for a validation run.  A flat `head -n` over the concatenated
    corpus would spend the whole budget inside a2 and prove nothing about c2.
    """
    tasks: list[Task] = []
    for dialect in dialects:
        for scenario in scenarios:
            chosen = load(dialect, scenario)[offset:]
            tasks.extend(chosen[:limit] if limit else chosen)
    return tasks
