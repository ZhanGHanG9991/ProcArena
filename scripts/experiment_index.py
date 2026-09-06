#!/usr/bin/env python3
"""Rebuild `results/experiments/index.json` from what is on disk.

A report should be able to pick the runs it wants without walking every scenario
directory and opening every manifest, and it should never have to trust the folder name
for anything but *finding* the run.  So the index carries both: the fields parsed out of
the name, and the numbers read out of the runs themselves.

Runs that pre-date the convention can be registered from wherever they live by passing
`--register <name>=<path-glob>`; the index records the real path, so nothing has to move.
"""

from __future__ import annotations

import argparse
import json
import math
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from scripts.experiment import parse  # noqa: E402

EXPERIMENTS = ROOT / "results" / "experiments"


def wilson(k: int, n: int) -> list[float]:
    if not n:
        return [0.0, 0.0]
    z, p = 1.959964, k / n
    centre = (p + z * z / (2 * n)) / (1 + z * z / n)
    half = (z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n))) / (1 + z * z / n)
    return [round(max(0.0, centre - half), 6), round(min(1.0, centre + half), 6)]


def read(folder: Path) -> dict:
    """One scenario directory: how many episodes, how many passed, what condition."""
    grades = folder / "grades.json"
    manifest = folder / "manifest.json"
    out = {"path": str(folder.relative_to(ROOT))}
    if manifest.is_file():
        m = json.loads(manifest.read_text(encoding="utf-8"))
        out["condition"] = m.get("condition", "")
        out["source_run"] = m.get("source_run") or m.get("multi_run", "")
        out["settings"] = m.get("settings", {})
    if grades.is_file():
        rows = json.loads(grades.read_text(encoding="utf-8")).get("results") or []
        passed = sum(1 for r in rows if r.get("correct"))
        out.update(tasks=len(rows), passed=passed,
                   ex=round(passed / len(rows), 6) if rows else 0.0,
                   wilson_95=wilson(passed, len(rows)),
                   recovered=sum(int(r.get("recovered") or 0) for r in rows),
                   oracle_size=sum(int(r.get("oracle_size") or 0) for r in rows))
    return out


def collect(name: str, base: Path) -> dict:
    fields = parse(name)
    scenarios = {}
    for folder in sorted(base.iterdir()):
        if folder.is_dir() and (folder / "manifest.json").is_file():
            scenarios[folder.name] = read(folder)
    graded = [s for s in scenarios.values() if "tasks" in s]
    tasks = sum(s["tasks"] for s in graded)
    passed = sum(s["passed"] for s in graded)
    return {"name": name,
            **{f: getattr(fields, f) for f in
               ("dialect", "mode", "solver", "budget", "stamp")},
            "path": str(base.relative_to(ROOT)),
            "scenarios": scenarios,
            "total": {"tasks": tasks, "passed": passed,
                      "ex": round(passed / tasks, 6) if tasks else 0.0,
                      "wilson_95": wilson(passed, tasks)}}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--register", action="append", default=[],
                        help="NAME=PATH for a run that lives outside results/experiments")
    args = parser.parse_args()

    found = {}
    if EXPERIMENTS.is_dir():
        for folder in sorted(EXPERIMENTS.iterdir()):
            # `_`-prefixed directories are scaffolding, not experiments -- `_registered`
            # holds links to runs that pre-date the convention and live elsewhere.
            if folder.is_dir() and not folder.name.startswith("_"):
                found[folder.name] = folder
        registered = EXPERIMENTS / "_registered"
        if registered.is_dir():
            for folder in sorted(registered.iterdir()):
                if folder.is_dir():
                    found[folder.name] = folder
    for item in args.register:
        name, _, path = item.partition("=")
        target = ROOT / path
        if not target.is_dir():
            raise SystemExit(f"no such directory: {target}")
        found[name] = target

    index = [collect(name, base) for name, base in sorted(found.items())]
    EXPERIMENTS.mkdir(parents=True, exist_ok=True)
    (EXPERIMENTS / "index.json").write_text(json.dumps(index, indent=2) + "\n",
                                            encoding="utf-8")
    for e in index:
        t = e["total"]
        print(f"{e['name']:52s} {t['passed']:4d}/{t['tasks']:<4d} "
              f"EX {100 * t['ex']:5.1f}%  ({len(e['scenarios'])} scenarios)")
    print(f"\n{len(index)} experiment(s) -> {EXPERIMENTS / 'index.json'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
