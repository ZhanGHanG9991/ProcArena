#!/usr/bin/env python3
"""Choose which filtered single-turn tasks a multi-turn run should be built from.

`multi build --limit N` takes the **first N by task id**, and that is not a sample.  Task
ids carry the original dataset index, which correlates with the source database and so
with how hard the task is; measured against the delivered pools, the first ten of a
scenario missed its Challenge EX by up to 38 points:

    a5   sample 87.5%  pool 49.2%      a4   sample 30.0%  pool 60.0%
    a3   sample 85.7%  pool 67.5%      a1   sample 44.4%  pool 60.0%

Tuning perturbation strength against a sample that far off is tuning against noise, so
this picks by the one property that matters -- whether the parent task passed its
single-turn grading -- and keeps the pool's pass/fail proportion.

Selection inside each bucket is `filter_singleturn._hash`, the same
`SHA256(seed:scenario:bucket:task_id)` ordering that chose the 120, so no task is ever
picked by hand and a rebuild picks the same ones.  `--shards` alternates **inside each
bucket**, so every shard gets the same proportion of passing and failing parents as the
whole -- a shard is then a meaningful sample on its own, which matters when one of them
fails and has to be reported separately.  (Alternating over the merged order instead
looks equivalent and is not: measured on a5 it left the two shards 15 points apart.)
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))

from scripts.filter_singleturn import _hash  # noqa: E402  -- the same ordering as the 120

SEED = "plbench-multiturn-v1"
SCENARIOS = ("a1", "a2", "a3", "a4", "a5", "b1", "b3", "b4")


def graded(scenario: str) -> dict[str, bool]:
    """task id -> did its single-turn episode pass EX.

    The stratification wants the parent's single-turn verdict, which is a *measurement*
    and so is not shipped with the corpus.  It appears under
    `datasets/direct/<sc>/tasks/<id>/evaluation/grade.json` once a single-turn
    experiment has been played and its grades written back beside the tasks; until then
    this returns nothing and `choose` samples unstratified.  See `unstratified` below --
    the caller is told which of the two it got.
    """
    root = ROOT / "datasets" / "direct" / scenario / "tasks"
    if not root.is_dir():
        raise SystemExit(f"no such filtered scenario: {root}")
    out = {}
    for folder in sorted(root.iterdir()):
        grade = folder / "evaluation" / "grade.json"
        if grade.is_file():
            out[folder.name] = bool(
                json.loads(grade.read_text(encoding="utf-8")).get("correct"))
    return out


def unstratified(scenario: str) -> list[str]:
    """Every task id in the pool, when no parent verdict is on disk to stratify by."""
    root = ROOT / "datasets" / "direct" / scenario / "tasks"
    return sorted(f.name for f in root.iterdir() if f.is_dir())


def choose(scenario: str, size: int, *, seed: str = SEED,
           shards: int = 1) -> list[list[str]]:
    """`size` task ids holding the pool's pass/fail proportion, split into `shards`.

    With no parent verdicts on disk there is one bucket rather than two, so the pick is
    the same deterministic hash order over the whole pool -- a sample, just not a
    proportion-preserving one.
    """
    marks = graded(scenario)
    if marks:
        buckets = {"pass": sorted(t for t, ok in marks.items() if ok),
                   "fail": sorted(t for t, ok in marks.items() if not ok)}
        total = len(marks)
    else:
        buckets = {"pool": unstratified(scenario)}
        total = len(buckets["pool"])
        if not total:
            raise SystemExit(f"{scenario}: no tasks under datasets/direct/{scenario}")
    size = min(size, total)

    # Largest-remainder, so the quotas sum to `size` exactly and the bucket with the
    # bigger fractional claim gets the odd one rather than whichever is checked first.
    exact = {name: len(ids) * size / total for name, ids in buckets.items()}
    quota = {name: int(value) for name, value in exact.items()}
    for name in sorted(buckets, key=lambda n: exact[n] - quota[n], reverse=True):
        if sum(quota.values()) >= size:
            break
        quota[name] += 1

    out: list[list[str]] = [[] for _ in range(max(1, shards))]
    for name, ids in buckets.items():
        ranked = sorted(ids, key=lambda t: _hash(seed, scenario, name, t))
        for index, task in enumerate(ranked[:quota[name]]):
            out[index % len(out)].append(task)
    return [sorted(shard) for shard in out]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--scenario", choices=SCENARIOS, required=True)
    parser.add_argument("--size", type=int, default=120)
    parser.add_argument("--shards", type=int, default=1)
    parser.add_argument("--shard", type=int, default=0,
                        help="1-based; 0 prints every shard's ids")
    parser.add_argument("--seed", default=SEED)
    parser.add_argument("--format", choices=("ids", "flags", "report"), default="ids")
    args = parser.parse_args()

    shards = choose(args.scenario, args.size, seed=args.seed, shards=args.shards)

    if args.format == "report":
        marks = graded(args.scenario)
        if not marks:
            print(f"{args.scenario}: pool {len(unstratified(args.scenario))} tasks, "
                  f"no parent verdicts on disk -- sampled unstratified")
            for index, shard in enumerate(shards, 1):
                print(f"  shard {index}: {len(shard):3d} tasks")
            return 0
        whole = sum(marks.values()) / len(marks)
        print(f"{args.scenario}: pool {len(marks)} tasks, single-turn EX {whole:.1%}")
        for index, shard in enumerate(shards, 1):
            ok = sum(marks[t] for t in shard)
            print(f"  shard {index}: {len(shard):3d} tasks, single-turn EX "
                  f"{ok / len(shard):.1%} ({ok}/{len(shard)})")
        picked = [t for shard in shards for t in shard]
        ok = sum(marks[t] for t in picked)
        print(f"  selected : {len(picked):3d} tasks, single-turn EX "
              f"{ok / len(picked):.1%}, drift {ok / len(picked) - whole:+.1%}")
        return 0

    wanted = shards if args.shard == 0 else [shards[args.shard - 1]]
    for shard in wanted:
        if args.format == "flags":
            print(" ".join(f"--task {t}" for t in shard))
        else:
            print("\n".join(shard))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
