#!/usr/bin/env python3
"""Grow the per-scenario dataset files past their original 100 records.

`derive_datasets.py` cut A1 and B2 out of the original text-to-PL/SQL corpus and stopped
at 100 records each, and the other nine files arrived at 100 by their own routes.  A
hundred is not enough to build tasks from, and the corpus has more: the hard, webridge and
logiccat splits hold ~550 usable records per dialect.

The reason the same original record can be appended to nine different scenario files is
that the *scenario is not in the record*.  `procarena/common/corpus.py` reads only `text`,
`plsql`, `database`, `schema`, `call` and the counters; the scenario comes from the file
name, and each single-turn recipe regenerates its own material (a2 rewrites the document,
a4 re-derives the template, b3 re-injects the bug, b4 re-carves the hole, ...).  So an
original record *is* an a2 record and a b3 record and a c1 record, and cross-scenario
reuse is already the norm -- 537 of the existing 1383 golds appear in more than one file.

Dedup is therefore scoped to the file being extended: an appended record must not repeat
one already in it, where "already in it" reaches through `original_plsql`, `pg_plsql` and
`oracle_plsql` so a scenario that rewrote its gold still matches its origin.  A1 and B2
additionally exclude each other, keeping the disjointness `derive_datasets.py` set up.

    python scripts/extend_datasets.py --source /path/to/original_datasets

Existing records are never touched -- the append leaves byte-identical prefixes, so every
`task_id` (`{dialect}_{scenario}_{index:03d}`, an enumerate index) keeps naming the record
it always named.  Re-running is a no-op once a file is at its target.

A5 is not extended here: an orchestration record needs component procedures
(`plsql1`/`plsql2`/`plsql3`) or a `builtin_functions` list, which original records do not
carry, and without them `single/recipes/a5.py:applicable` drops every one.  A5 grows via
`scripts/build_a5_extension.py`, which runs the original orchestration builder over the
candidates this script writes with `--emit-a5-candidates`.

Rebuild order, if it ever comes to that: `derive_datasets.py` first (it rewrites A1/B2
back down to 100 records), then this.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from derive_datasets import (  # noqa: E402  (sibling script, same directory)
    DATABASES,
    DATASETS,
    DIALECTS,
    ROOT,
    SPLITS,
    WRITE_FLAGS,
    interleave,
    load_split,
    split_file,
)

# The prose label a record carries in its `scenario` field.  Code never reads it -- the
# scenario comes from the file name -- but every existing record has one, and an appended
# record that did not would be the only one in the corpus without it.
LABELS = {
    "a1": "direct_intent",
    "a2": "doc_grounding",
    "a3": "example_grounding",
    "a4": "template_instantiation",
    "a5": "plsql_orchestration",
    "b1": "functional_edit",
    "b2": "performance_optimization",
    "b3": "error_correction",
    "b4": "code_completion",
    "c1": "sql_encapsulation",
    # C2 is a migration, so its label names the direction, which is dialect-dependent:
    # the postgres file holds oracle->pg tasks and vice versa.
    "c2": {"postgres": "oracle_to_pg", "oracle": "pg_to_oracle"},
}

EXTENDABLE = ("a1", "a2", "a3", "a4", "b1", "b2", "b3", "b4", "c1", "c2")
TARGET = 300

# Fields whose value can be the origin gold of a record whose own `plsql` was rewritten:
# a5/b1 keep the pre-rewrite procedure in `original_plsql`, c2 keeps the untranslated side.
ORIGIN_FIELDS = ("plsql", "original_plsql", "pg_plsql", "oracle_plsql")


def norm(value) -> str:
    """Whitespace-insensitive form of a procedure, for comparing golds across files."""
    return re.sub(r"\s+", " ", str(value or "")).strip()


def label(scenario: str, dialect: str) -> str:
    entry = LABELS[scenario]
    return entry[dialect] if isinstance(entry, dict) else entry


def dataset_path(dialect: str, scenario: str) -> Path:
    return DATASETS / f"{dialect}_{scenario}_final.json"


def read_dataset(dialect: str, scenario: str) -> list[dict]:
    path = dataset_path(dialect, scenario)
    if not path.is_file():
        raise SystemExit(f"missing dataset file: {path}")
    return json.loads(path.read_text(encoding="utf-8"))


def keys_of(records: list[dict]) -> set:
    """Every (database, gold) pair a set of records stands for, origins included."""
    found = set()
    for record in records:
        database = str(record.get("database") or "")
        for field in ORIGIN_FIELDS:
            gold = norm(record.get(field))
            if gold:
                found.add((database, gold))
    return found


def build_pool(source: Path, dialect: str) -> tuple[list[dict], dict[str, int]]:
    """The eligible records of one dialect, in the interleaved order derive_datasets uses.

    Same three filters as the derivation: the database has to be loadable, the record has
    to write something (a scenario graded by table state needs the state to move), and the
    pool must not already hold that (database, gold).
    """
    streams = []
    for split in SPLITS:
        path = split_file(source, dialect, split)
        if path is None:
            raise SystemExit(f"no {dialect} {split} split under {source}")
        streams.append(load_split(path, split))

    seen: set = set()
    pool: list[dict] = []
    dropped: dict[str, int] = {}
    for item in interleave(streams):
        record = item["record"]
        database = str(record.get("database") or "")
        reason = None
        if not (DATABASES / f"{dialect}_databases" / f"{database}.sql").is_file():
            reason = "no_dump"
        elif not any(int(record.get(flag) or 0) for flag in WRITE_FLAGS):
            reason = "no_write"
        else:
            key = (database, norm(record.get("plsql")))
            if key in seen:
                reason = "duplicate"
            else:
                seen.add(key)
        if reason:
            dropped[reason] = dropped.get(reason, 0) + 1
            continue
        item["key"] = (database, norm(record.get("plsql")))
        pool.append(item)
    return pool, dropped


TWIN = {"a1": "b2", "b2": "a1"}


def excluded(dialect: str, scenario: str) -> set:
    """What this file may not repeat: itself, plus its A1/B2 twin."""
    keys = keys_of(read_dataset(dialect, scenario))
    twin = TWIN.get(scenario)
    if twin:
        keys |= keys_of(read_dataset(dialect, twin))
    return keys


def twin_targets(pool: list[dict], dialect: str, target: int) -> dict[str, int]:
    """How far A1 and B2 can each grow while staying disjoint from each other.

    Every other pair of scenarios may share a gold, so each takes what it wants from the
    pool independently.  A1 and B2 may not, which makes them one budget of ~550 records
    against a joint demand of 2 x `target`.  Splitting the shortfall evenly matters
    because the alternative is alphabetical: whichever runs first eats its fill and the
    other lives on the remainder, which is an ordering artefact, not a decision.
    """
    taken = keys_of(read_dataset(dialect, "a1")) | keys_of(read_dataset(dialect, "b2"))
    share = len([item for item in pool if item["key"] not in taken]) // 2
    return {scenario: min(target, len(read_dataset(dialect, scenario)) + share)
            for scenario in TWIN}


def emit(item: dict, scenario: str, dialect: str) -> dict:
    """An original record, shaped like the a1/b2 records derive_datasets already writes."""
    return {"scenario": label(scenario, dialect), **item["record"],
            "source_file": item["_file"], "source_index": item["_index"]}


def split_counts(items: list[dict]) -> dict[str, int]:
    counts: dict[str, int] = {}
    for item in items:
        counts[item["_split"]] = counts.get(item["_split"], 0) + 1
    return counts


def extend(pool: list[dict], dialect: str, scenario: str, target: int) -> tuple[int, int]:
    records = read_dataset(dialect, scenario)
    if len(records) >= target:
        return 0, len(records)

    skip = excluded(dialect, scenario)
    fresh = [item for item in pool if item["key"] not in skip]
    chosen = fresh[:target - len(records)]
    if not chosen:
        return 0, len(records)

    path = dataset_path(dialect, scenario)
    path.write_text(
        json.dumps(records + [emit(item, scenario, dialect) for item in chosen],
                   ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"{path.relative_to(ROOT)}  {len(records)} -> {len(records) + len(chosen)}  "
          f"+{len(chosen)} {split_counts(chosen)}  (headroom left {len(fresh) - len(chosen)})")
    return len(chosen), len(records) + len(chosen)


def emit_a5_candidates(pool: list[dict], dialect: str, out_dir: Path) -> None:
    """Write what A5 could still be built from, in the original corpus's own format.

    The builder in the old pipeline takes `--dataset <original json>`, so the candidate
    file is a plain list of original records.  Provenance travels beside it, keyed by
    (database, gold), because the builder keeps the gold -- verbatim in the builtin
    variant, moved to `original_plsql` in compose -- and that is what maps a built record
    back to the row it came from.
    """
    skip = excluded(dialect, "a5")
    fresh = [item for item in pool if item["key"] not in skip]

    out_dir.mkdir(parents=True, exist_ok=True)
    candidates = out_dir / f"{dialect}_a5_candidates.json"
    candidates.write_text(
        json.dumps([item["record"] for item in fresh], ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8")
    (out_dir / f"{dialect}_a5_candidates.provenance.json").write_text(
        json.dumps([{"database": item["key"][0], "gold": item["key"][1],
                     "source_file": item["_file"], "source_index": item["_index"]}
                    for item in fresh], ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8")
    print(f"{candidates}  {len(fresh)} candidates  {split_counts(fresh)}")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--source", required=True, type=Path,
                        help="directory holding <dialect>_data_<split>_test_N.json")
    parser.add_argument("--dialect", action="append", choices=DIALECTS,
                        help="repeatable; default both")
    parser.add_argument("--scenario", action="append", choices=EXTENDABLE,
                        help=f"repeatable; default all of {' '.join(EXTENDABLE)}")
    parser.add_argument("--target", type=int, default=TARGET,
                        help=f"records per file to reach (default {TARGET})")
    parser.add_argument("--emit-a5-candidates", type=Path, metavar="DIR",
                        help="also write the A5 candidate pool here, for "
                             "scripts/build_a5_extension.py")
    args = parser.parse_args(argv)

    for dialect in args.dialect or DIALECTS:
        pool, dropped = build_pool(args.source, dialect)
        print(f"{dialect}: pool {len(pool)} eligible, dropped {dropped or '{}'}")
        chosen = args.scenario or EXTENDABLE
        capped = twin_targets(pool, dialect, args.target) if "a1" in chosen and "b2" in chosen else {}
        added = 0
        for scenario in chosen:
            count, _ = extend(pool, dialect, scenario, capped.get(scenario, args.target))
            added += count
        if not added:
            print(f"  nothing to add: every file is already at {args.target}")
        if args.emit_a5_candidates:
            emit_a5_candidates(pool, dialect, args.emit_a5_candidates)
    return 0


if __name__ == "__main__":
    sys.exit(main())
