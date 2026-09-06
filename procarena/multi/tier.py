"""Difficulty tiers, derived by reversion. Design 10.2, and it is why they are free.

Every perturbation is a recorded, invertible span edit, so the z = 0 variant of a task is
the z = 1 task with its contradiction spans reverted and its `C*` entries dropped from the
oracle -- a mechanical transform of a finished record, with no rebuild and no model call.
The same holds for ablating jargon or masking alone.  **Build once at the full count;
derive every weaker tier by reversion.**

It is also the cheapest possible smoke test of P4: a tier transform that produces a corrupt
file means the edit log was wrong, and the edit log is the whole correctness story.
"""

from __future__ import annotations

import json
import shutil
from pathlib import Path

from ..common import edits as edit_ops
from ..common.edits import Edit
from .oracle import PREFIX

NAMES = {"jargon": "no-jargon", "commonsense": "no-commonsense",
         "reasoning": "no-reasoning", "mask": "no-mask",
         "contradiction": "no-contradiction",
         "env_contradiction": "no-env-contradiction"}


def _edits_of(layer: dict, surface: str) -> list[Edit]:
    return [Edit(start=item["start"], end=item["end"], original=item["original"],
                 replacement=item["replacement"], surface=item["surface"],
                 result_start=item["result_start"], result_end=item["result_end"])
            for item in layer["edits"] if item["surface"] == surface]


def one(folder: Path, target: Path, drop: str) -> dict:
    """Derive one tier of one task. Returns what changed, for the console line."""
    record = json.loads((folder / "task.json").read_text(encoding="utf-8"))
    log = json.loads((folder / "edits.json").read_text(encoding="utf-8"))["layers"]

    names = {"prompt": record["multiturn_prompt"]}
    for material in record.get("materials") or []:
        names[material["file"]] = (folder / material["file"]).read_text(encoding="utf-8")

    # Newest layer first, exactly as P4 reverts: a later operator's edits are recorded
    # against the text an earlier one produced, so they have to come off first.
    kept = []
    for layer in reversed(log):
        if layer["op"] == drop:
            for surface in list(names):
                items = _edits_of(layer, surface)
                if items:
                    names[surface] = edit_ops.revert(names[surface], items)
        else:
            kept.append(layer)
    kept.reverse()

    prefix = PREFIX[drop]
    record["oracle"] = [entry for entry in record["oracle"] if entry["op"] != drop]
    record["multiturn_prompt"] = names.pop("prompt")
    block = record["multi_turn"]
    block["tier"] = NAMES[drop]
    block["counts"] = {**block.get("counts", {}), drop: 0}
    block["applied"] = {**block.get("applied", {}), drop: 0}
    for material in record.get("materials") or []:
        material["perturbed"] = material["perturbed"] and material["file"] in names

    target.mkdir(parents=True, exist_ok=True)
    for name, text in names.items():
        (target / name).write_text(text, encoding="utf-8")
    (target / "task.json").write_text(
        json.dumps(record, ensure_ascii=False, indent=2), encoding="utf-8")
    (target / "edits.json").write_text(
        json.dumps({"layers": kept}, ensure_ascii=False, indent=2), encoding="utf-8")
    return {"task_id": record["task_id"], "dropped": prefix,
            "entries": len(record["oracle"])}


def derive(run_dir: Path, into: Path, drop: str) -> list[dict]:
    out = []
    for folder in sorted((run_dir / "tasks").iterdir()):
        if not (folder / "task.json").is_file():
            continue
        out.append(one(folder, into / "tasks" / folder.name, drop))
    for name in ("manifest.json",):
        source = run_dir / name
        if source.is_file():
            into.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, into / name)
    return out
