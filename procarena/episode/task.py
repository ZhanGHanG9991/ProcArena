"""Loading a built multi-turn task, and the views the episode takes of it.

The modules split into groups (design 2), and the split *is* the design:

* what the **solver** is given -- the perturbed prompt and materials, and nothing else;
* what the **complete-information modules** are given -- the single-turn parent's prompt
  and materials, and the gold.  The Selector and the `gold`/`snippet` fallbacks share it,
  which is why it is rendered once here rather than in three prompt modules;
* what the **loc fallback** is given -- `available_requirements()`, and no gold at all.
  That is the whole of design 3.3a: the gold was read once, at construction time, by a
  stage that emitted prose, and nothing at episode time holds it.

Neither the oracle nor the inventory is part of any view.  Both are the harness's own
record; what reaches the solver is one `answer` string at a time from the first, and an
answer written from one or two items of the second.
"""

from __future__ import annotations

import json
from dataclasses import dataclass, field
from pathlib import Path

from ..common.config import MULTI_RESULTS, SINGLE_RESULTS
from ..multi.oracle import Entry, from_record
from ..multi.requirements import Requirement
from ..multi.requirements import from_record as requirement_from_record

# A single-turn task can be played by the same harness, and the pair is the whole point:
# "single-turn score minus multi-turn score is the cost of the missing information *only
# if nothing else moved*" (multi-turn design 2.1). Running the two through one loop, one
# submission channel and one grader is what keeps that true -- the only differences are
# the task text and which tools exist.
STAGES = ("multi", "single")


class NotLoadable(RuntimeError):
    """A task directory that cannot be turned into an episode."""


@dataclass
class Parent:
    """The single-turn task this one was perturbed from."""

    run: str
    task_id: str
    prompt: str
    materials: dict = field(default_factory=dict)


@dataclass
class Task:
    task_id: str
    scenario: str
    dialect: str
    prompt: str
    materials: dict = field(default_factory=dict)     # filename -> text, as shipped
    material_kinds: list = field(default_factory=list)
    framing: dict = field(default_factory=dict)
    oracle: list = field(default_factory=list)        # list[Entry]
    requirements: list = field(default_factory=list)  # list[Requirement]
    db_context: dict = field(default_factory=dict)
    grading: dict = field(default_factory=dict)
    gold_plsql: str = ""
    calls: list = field(default_factory=list)
    multi_turn: dict = field(default_factory=dict)
    record: dict = field(default_factory=dict)
    parent: Parent | None = None
    directory: Path | None = None

    stage: str = "multi"

    @property
    def tier(self) -> str:
        return self.multi_turn.get("tier", "single-turn" if self.stage == "single" else "")

    def entry(self, entry_id: str) -> Entry | None:
        return next((item for item in self.oracle if item.id == entry_id), None)

    def requirement(self, item_id: str) -> Requirement | None:
        return next((item for item in self.requirements if item.id == item_id), None)

    def available_requirements(self) -> list:
        """The inventory minus everything the oracle already answers (design 3.3a).

        Decided against the oracle this task *loaded*, not against the one it was built
        with: `multi tier` derives a weaker task by deleting entries, and an item that was
        disabled only because C1 owned its fact is answerable again once C1 is gone.

        The exclusion is the interlock.  Without it a solver who cannot get F2 to match --
        or who simply rephrases until it does not -- collects the perturbed fact from the
        fallback instead, and the reply looks perfectly ordinary.  That is a measurement
        leak rather than a code leak, and it is the one that would not show up in a
        transcript review.
        """
        ids = {entry.id for entry in self.oracle}
        return [item for item in self.requirements
                if not (set(item.covers) & ids)]

    def solver_view(self) -> str:
        """The materials as the solver receives them: perturbed, and complete.

        The file a diff submission anchors against is numbered.  The submission format
        asks for a 1-based `line` into that file, and rendering it unnumbered made the
        solver count the lines itself: measured over b3, 51 of 80 pilot failures were
        "`old` runs past the end of the file", which is a miscount and not a wrong
        repair.  Numbering removes that tax without giving anything away -- locating the
        defect is still entirely the solver's job.
        """
        return _files(self.materials, anchor=(self.grading or {}).get("against", ""))

    def complete_view(self) -> str:
        """Everything F3 and the Selector are allowed to know (design 3.3, 4)."""
        if self.parent is None:
            raise NotLoadable(f"{self.task_id}: the single-turn parent is not resolvable, "
                              f"so the complete-information modules cannot run")
        blocks = [
            "=== THE TASK AS ORIGINALLY SPECIFIED (complete and correct) ===",
            self.parent.prompt,
            _files(self.parent.materials),
            "=== THE REFERENCE SOLUTION ===",
            "```sql", self.gold_plsql.strip(), "```",
        ]
        return "\n\n".join(block for block in blocks if block.strip())


def _files(materials: dict, anchor: str = "") -> str:
    blocks = []
    for name, text in materials.items():
        body = _numbered(text) if name and name == anchor else text
        blocks.append(f"--- {name} ---\n{body}")
    return "\n\n".join(blocks)


def _numbered(text: str) -> str:
    """`   1| line` for each line, so a 1-based `line` anchor can be read off."""
    lines = text.split("\n")
    width = len(str(len(lines)))
    return "\n".join(f"{index:>{width}}| {line}"
                      for index, line in enumerate(lines, start=1))


def load(run: str, task_id: str, *, with_parent: bool = True,
         stage: str = "multi") -> Task:
    if stage not in STAGES:
        raise NotLoadable(f"unknown stage: {stage!r}")
    root = MULTI_RESULTS if stage == "multi" else SINGLE_RESULTS
    directory = root / run / "tasks" / task_id
    path = directory / "task.json"
    if not path.is_file():
        raise NotLoadable(f"no such {stage}-turn task: {path}")
    record = json.loads(path.read_text(encoding="utf-8"))

    materials = {}
    for item in record.get("materials") or []:
        name = item.get("file", "")
        source = directory / name
        if not source.is_file():
            raise NotLoadable(f"{task_id}: material {name!r} is missing from {directory}")
        materials[name] = source.read_text(encoding="utf-8")

    multi_turn = record.get("multi_turn") or {}
    task = Task(
        task_id=record.get("task_id", task_id),
        scenario=record.get("scenario", ""),
        dialect=record.get("dialect", ""),
        prompt=record.get("multiturn_prompt") or record.get("singleturn_prompt", ""),
        materials=materials,
        material_kinds=list(record.get("materials") or []),
        framing=record.get("framing") or {},
        oracle=[from_record(item) for item in (record.get("oracle") or [])],
        requirements=[requirement_from_record(item)
                      for item in (record.get("requirements") or [])],
        db_context=record.get("db_context") or {},
        grading=record.get("grading") or {},
        gold_plsql=record.get("gold_plsql", ""),
        calls=list(record.get("calls") or []),
        multi_turn=multi_turn,
        record=record,
        directory=directory,
        stage=stage,
    )
    if with_parent and stage == "multi":
        task.parent = _parent(multi_turn)
    return task


def _parent(multi_turn: dict) -> Parent | None:
    run, task_id = multi_turn.get("single_run", ""), multi_turn.get("single_task", "")
    if not run or not task_id:
        return None
    directory = SINGLE_RESULTS / run / "tasks" / task_id
    path = directory / "task.json"
    if not path.is_file():
        return None
    record = json.loads(path.read_text(encoding="utf-8"))
    materials = {}
    for item in record.get("materials") or []:
        source = directory / item.get("file", "")
        if source.is_file():
            materials[item["file"]] = source.read_text(encoding="utf-8")
    return Parent(run, task_id, record.get("singleturn_prompt", ""), materials)


def ids(run: str, *, stage: str = "multi") -> list[str]:
    root = (MULTI_RESULTS if stage == "multi" else SINGLE_RESULTS) / run / "tasks"
    if not root.is_dir():
        raise NotLoadable(f"no such {stage}-turn run: {root}")
    return sorted(item.name for item in root.iterdir() if (item / "task.json").is_file())
