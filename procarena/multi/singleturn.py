"""Loading a finished single-turn task. The analogue of `single/basetasks.py`.

One rule is worth stating where it is enforced rather than only in the design: the
single-turn `hidden` block is the answer key to the *code* -- A4's slot bindings, B3's
mutations, B4's removed code, C1's constant values.  It is loaded, because P4 re-runs
those identity checks and A2's mask selection reads the coverage inventory, and it is
**never copied into the emitted record** (design 8).  `emit()` in `pipeline.py` builds the
record field by field for that reason, and `tests/multi/test_oracle.py` asserts no key of
`hidden` reaches it.
"""

from __future__ import annotations

import json
from dataclasses import dataclass, field
from pathlib import Path

from ..common.config import SINGLE_RESULTS


@dataclass
class SingleTurnTask:
    """One directory under `results/singleturn/<run>/tasks/`, read back."""

    task_id: str
    scenario: str
    dialect: str
    prompt: str
    materials: dict[str, str]          # file name -> its exact text
    kinds: dict[str, str]              # file name -> what the record calls it
    db_context: dict
    grading: dict
    gold_plsql: str
    calls: list[str]
    identity: dict
    hidden: dict = field(default_factory=dict)   # never emitted; see the module docstring
    single_run: str = ""
    folder: Path | None = None

    @property
    def variant(self) -> str:
        """A5's `compose` / `builtin`, empty for every other scenario."""
        return str(self.identity.get("variant") or "")


def run_dir(run: str) -> Path:
    return SINGLE_RESULTS / run


def load(run: str, *, task_ids: set[str] | None = None,
         scenarios: tuple[str, ...] | None = None,
         dialects: tuple[str, ...] | None = None) -> list[SingleTurnTask]:
    root = run_dir(run) / "tasks"
    if not root.is_dir():
        raise SystemExit(f"no such single-turn run: {run_dir(run)}")

    tasks: list[SingleTurnTask] = []
    for folder in sorted(root.iterdir()):
        manifest = folder / "task.json"
        if not folder.is_dir() or not manifest.is_file():
            continue
        record = json.loads(manifest.read_text(encoding="utf-8"))
        if task_ids is not None and record["task_id"] not in task_ids:
            continue
        if scenarios and record["scenario"] not in scenarios:
            continue
        if dialects and record["dialect"] not in dialects:
            continue

        materials, kinds = {}, {}
        for item in record.get("materials") or []:
            name = item["file"]
            materials[name] = (folder / name).read_text(encoding="utf-8")
            kinds[name] = item.get("kind", "")

        block = record.get("single_turn") or {}
        tasks.append(SingleTurnTask(
            task_id=record["task_id"],
            scenario=record["scenario"],
            dialect=record["dialect"],
            prompt=record["singleturn_prompt"],
            materials=materials,
            kinds=kinds,
            db_context=record.get("db_context") or {},
            grading=record.get("grading") or {},
            gold_plsql=record.get("gold_plsql", ""),
            calls=list(record.get("calls") or []),
            identity=block.get("identity") or {},
            hidden=block.get("hidden") or {},
            single_run=run,
            folder=folder,
        ))
    return tasks
