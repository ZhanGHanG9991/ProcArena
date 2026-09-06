"""Reading finished base tasks back off disk, as the unit single-turn construction works on.

A base task artefact is the source corpus record with four things added
(`modified_plsql`, `wellrounded_prompt`, `calls`, `base_task`), so it is a superset of
what `common.corpus.Task` wants.  `BaseTask.task` hands exactly that back, which is what
lets `common.ex` and the database drivers work here without knowing this stage exists.
"""

from __future__ import annotations

import json
from dataclasses import dataclass
from functools import cached_property
from pathlib import Path

from ..common.config import BASE_RESULTS
from ..common.corpus import Task
from ..common.schema_text import render


@dataclass
class BaseTask:
    task_id: str
    dialect: str
    scenario: str
    database: str
    record: dict
    source_path: Path

    @property
    def modified_plsql(self) -> str:
        return str(self.record["modified_plsql"])

    @property
    def wellrounded_prompt(self) -> str:
        return str(self.record["wellrounded_prompt"])

    @property
    def calls(self) -> list[str]:
        return list(self.record.get("calls") or [])

    @property
    def plsql(self) -> str:
        """The pre-S1 gold. B1 needs it as an anchor; nothing else should read it."""
        return str(self.record.get("plsql") or "")

    @property
    def rounds(self) -> list[dict]:
        return list((self.record.get("base_task") or {}).get("rounds") or [])

    @property
    def rules(self) -> list[str]:
        return [str(item.get("new_rule") or "") for item in self.rounds]

    @property
    def tables(self) -> list[str]:
        """The tables the corpus flagged as in scope, when it flagged any."""
        return [str(name) for name in (self.record.get("table") or [])]

    @cached_property
    def schema_text(self) -> str:
        return render(self.record.get("schema"))

    @cached_property
    def task(self) -> Task:
        """The corpus-shaped view, for `common.ex` and the database drivers."""
        block = self.record.get("base_task") or {}
        return Task(task_id=self.task_id, dialect=self.dialect, scenario=self.scenario,
                    index=int(block.get("source_index") or 0),
                    source=str(block.get("source") or ""), record=self.record)

    @property
    def preamble(self) -> list[str]:
        return self.task.preamble


def run_dir(run: str) -> Path:
    path = BASE_RESULTS / run
    if not path.is_dir():
        raise SystemExit(f"no such base run: {path}")
    return path


def load(run: str, *, task_ids: set[str] | None = None,
         scenarios: tuple[str, ...] | None = None,
         dialects: tuple[str, ...] | None = None) -> list[BaseTask]:
    """Every finished base task of a run, filtered, in task-id order."""
    tasks = []
    for path in sorted((run_dir(run) / "tasks").glob("*.json")):
        record = json.loads(path.read_text(encoding="utf-8"))
        block = record.get("base_task") or {}
        task_id = str(block.get("task_id") or path.stem)
        dialect = str(block.get("dialect") or "")
        scenario = str(block.get("scenario") or "")
        if task_ids is not None and task_id not in task_ids:
            continue
        if scenarios is not None and scenario not in scenarios:
            continue
        if dialects is not None and dialect not in dialects:
            continue
        tasks.append(BaseTask(task_id=task_id, dialect=dialect, scenario=scenario,
                              database=str(block.get("database")
                                           or record.get("database") or ""),
                              record=record, source_path=path))
    return tasks
