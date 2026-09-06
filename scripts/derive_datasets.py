#!/usr/bin/env python3
"""Derive the A1 and B2 dataset files from the original text-to-PL/SQL corpus.

A1 (Direct Intent) needs data rather than design: the original records -- a requirement,
a gold procedure, a call suite, a database and its rendered schema -- *are* A1 records.
B2 (Performance Optimization) draws on the same pool, because any gold can be the
reference a slow version is derived from (single-turn design 4, B2).  So both scenarios
are slices of one pool, and the slicing is deterministic so that it can be rerun.

    python scripts/derive_datasets.py --source /path/to/original_datasets

Per dialect, the pool is the hard, webridge and logiccat splits, interleaved record by
record (h0, w0, l0, h1, w1, l1, ...) so the first N carry every split at the same rate.
A record is kept when its database dump exists under databases/<dialect>_databases/,
it has at least one write (S4 needs the state to move), and its (database, plsql) pair has
not been seen.  A1 is the first 100 of the pool, B2 the next 100, so the two never share a
record.  Every emitted record keeps the original keys and gains `scenario`, `source_file`
and `source_index` for provenance.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATASETS = ROOT / "datasets"
DATABASES = ROOT / "databases"

DIALECTS = ("postgres", "oracle")
SPLITS = ("hard", "webridge", "logiccat")
SCENARIOS = {"a1": "direct_intent", "b2": "performance_optimization"}
PER_FILE = 100
WRITE_FLAGS = ("insert", "update", "delete")


def split_file(source: Path, dialect: str, split: str) -> Path | None:
    pattern = re.compile(rf"^{dialect}_data_{split}_test_\d+\.json$")
    found = sorted(path for path in source.iterdir() if pattern.match(path.name))
    return found[0] if found else None


def load_split(path: Path, split: str) -> list[dict]:
    records = json.loads(path.read_text(encoding="utf-8"))
    return [{"_split": split, "_file": path.name, "_index": index, "record": record}
            for index, record in enumerate(records)]


def interleave(streams: list[list[dict]]) -> list[dict]:
    out: list[dict] = []
    cursors = [0] * len(streams)
    while True:
        progressed = False
        for position, stream in enumerate(streams):
            if cursors[position] < len(stream):
                out.append(stream[cursors[position]])
                cursors[position] += 1
                progressed = True
        if not progressed:
            return out


def eligible(item: dict, dialect: str, seen: set) -> str | None:
    record = item["record"]
    database = str(record.get("database") or "")
    if not (DATABASES / f"{dialect}_databases" / f"{database}.sql").is_file():
        return "no_dump"
    if not any(int(record.get(flag) or 0) for flag in WRITE_FLAGS):
        return "no_write"
    key = (database, str(record.get("plsql") or "").strip())
    if key in seen:
        return "duplicate"
    seen.add(key)
    return None


def derive(source: Path, dialect: str) -> tuple[dict[str, list[dict]], dict]:
    streams = []
    for split in SPLITS:
        path = split_file(source, dialect, split)
        if path is None:
            raise SystemExit(f"no {dialect} {split} split under {source}")
        streams.append(load_split(path, split))

    seen: set = set()
    kept: list[dict] = []
    dropped: dict[str, int] = {}
    for item in interleave(streams):
        reason = eligible(item, dialect, seen)
        if reason:
            dropped[reason] = dropped.get(reason, 0) + 1
            continue
        kept.append(item)

    if len(kept) < PER_FILE * len(SCENARIOS):
        raise SystemExit(f"{dialect}: only {len(kept)} eligible records, need "
                         f"{PER_FILE * len(SCENARIOS)}")

    out: dict[str, list[dict]] = {}
    offset = 0
    for scenario, label in SCENARIOS.items():
        chosen = kept[offset:offset + PER_FILE]
        offset += PER_FILE
        out[scenario] = [
            {"scenario": label, **item["record"],
             "source_file": item["_file"], "source_index": item["_index"]}
            for item in chosen
        ]
    summary = {"pool": sum(len(stream) for stream in streams), "eligible": len(kept),
               "dropped": dropped,
               "splits": {scenario: _split_counts(records)
                          for scenario, records in out.items()}}
    return out, summary


def _split_counts(records: list[dict]) -> dict[str, int]:
    counts: dict[str, int] = {}
    for record in records:
        split = re.sub(r"^(?:postgres|oracle)_data_", "", record["source_file"])
        split = re.sub(r"_test_\d+\.json$", "", split)
        counts[split] = counts.get(split, 0) + 1
    return counts


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--source", required=True, type=Path,
                        help="directory holding <dialect>_data_<split>_test_N.json")
    parser.add_argument("--dialect", action="append", choices=DIALECTS,
                        help="repeatable; default both")
    args = parser.parse_args(argv)

    for dialect in args.dialect or DIALECTS:
        files, summary = derive(args.source, dialect)
        for scenario, records in files.items():
            path = DATASETS / f"{dialect}_{scenario}_final.json"
            path.write_text(json.dumps(records, ensure_ascii=False, indent=2) + "\n",
                            encoding="utf-8")
            print(f"{path.relative_to(ROOT)}  {len(records)} records  "
                  f"{summary['splits'][scenario]}")
        print(f"  {dialect}: pool {summary['pool']}, eligible {summary['eligible']}, "
              f"dropped {summary['dropped']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
