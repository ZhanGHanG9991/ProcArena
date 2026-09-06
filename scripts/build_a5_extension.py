#!/usr/bin/env python3
"""Grow the A5 dataset files by running the original orchestration builder.

A5 is the one scenario `extend_datasets.py` cannot extend by appending.  Every other
recipe regenerates its material from the gold, so an original record is already a record
of that scenario; A5 instead needs things the original corpus does not carry -- the
component procedures a `compose` item is assembled from (`plsql1`/`plsql2`/`plsql3`), or
the `builtin_functions` catalogue a `builtin` item names.  Without them
`single/recipes/a5.py:applicable` drops the record as `components_orphaned`.

Those fields are *built*, and the builder that built the existing 100 records still
exists, in the previous generation of this project:

    tmp/PLBench/benchmark_generation/scenario_a/a5_orchestration/build_orchestration.py

It is not vendored or reimplemented here.  This script feeds it the candidates
`extend_datasets.py --emit-a5-candidates` wrote, in batches, until the dataset file
reaches its target, and appends what survives.  The builder does its own validation
against a live database -- every procedure has to compile, the calls have to move the
data, ablating any one component's CALL has to change the outcome -- so a record that
comes back is a record that ran.

    python scripts/build_a5_extension.py --candidates <dir> --dialect postgres

The builder keeps the original gold: verbatim in `plsql` for a builtin item, moved to
`original_plsql` for compose, where `plsql` becomes the new orchestrator.  That is what
maps a built record back to the candidate it came from, and so to the `source_file` /
`source_index` provenance every other appended record carries.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATASETS = ROOT / "datasets"
BUILDER = Path("benchmark_generation/scenario_a/a5_orchestration/build_orchestration.py")

DIALECTS = ("postgres", "oracle")
TARGET = 220
BATCH = 150
LABEL = "plsql_orchestration"


def norm(value) -> str:
    return re.sub(r"\s+", " ", str(value or "")).strip()


def dataset_path(dialect: str) -> Path:
    return DATASETS / f"{dialect}_a5_final.json"


def origin_key(record: dict) -> tuple[str, str]:
    """The candidate a built record came from: compose moved the gold, builtin kept it."""
    database = str(record.get("database") or "")
    return database, norm(record.get("original_plsql") or record.get("plsql"))


def run_builder(candidates: list[dict], dialect: str, args, tag: str) -> list[dict]:
    """One builder invocation over one batch, returning the records that survived."""
    work = Path(args.work) / dialect
    work.mkdir(parents=True, exist_ok=True)
    # The builder refuses a dataset whose name contradicts --dialect, so the dialect has
    # to be in the file name -- and it derives its output name from this stem.
    batch = work / f"{dialect}_a5_{tag}.json"
    batch.write_text(json.dumps(candidates, ensure_ascii=False, indent=2) + "\n",
                     encoding="utf-8")

    env = dict(os.environ)
    env["PYTHONPATH"] = str(args.builder_root)
    if args.base_url:
        env["LAOZHANG_BASE_URL"] = args.base_url

    command = [args.python, str(BUILDER), "--dataset", str(batch), "--dialect", dialect,
               "--variant", args.variant, "--provider", args.provider,
               "--workers", str(args.workers), "--output-dir", str(work)]
    if args.model:
        command += ["--model", args.model]

    # The builder puts the kept count in the output filename, so a rerun of the same batch
    # tag writes a *different* file beside the old one -- and picking by name sorts "26"
    # before "99", which silently reads the previous run's output.  Take whatever appeared
    # while this invocation ran instead.
    pattern = f"{batch.stem}_orchestration_*.json"
    before = set(work.glob(pattern))

    print(f"[{dialect}] batch {tag}: {len(candidates)} candidates -> {' '.join(command[1:])}",
          flush=True)
    result = subprocess.run(command, cwd=args.builder_root, env=env,
                            capture_output=True, text=True)
    sys.stdout.write(result.stdout[-4000:])
    if result.returncode != 0:
        sys.stderr.write(result.stderr[-4000:])
        raise SystemExit(f"[{dialect}] builder failed with {result.returncode}")

    fresh = set(work.glob(pattern)) - before
    if not fresh:
        print(f"[{dialect}] batch {tag}: builder kept nothing", flush=True)
        return []
    return [record for path in sorted(fresh)
            for record in json.loads(path.read_text(encoding="utf-8"))]


def absorb(records: list[dict], built: list[dict], taken: set, provenance: dict,
           target: int) -> int:
    """Append what the builder kept, minus anything already standing for that candidate."""
    added = 0
    for record in built:
        if len(records) >= target:
            break
        key = origin_key(record)
        if key in taken:
            continue
        taken.add(key)
        entry = provenance.get(key)
        records.append({"scenario": LABEL, **record,
                        "source_file": (entry or {}).get("source_file", ""),
                        "source_index": (entry or {}).get("source_index", -1)})
        added += 1
    return added


def load_state(dialect: str, args) -> tuple[list[dict], set, dict]:
    records = json.loads(dataset_path(dialect).read_text(encoding="utf-8"))
    # A gold already in the file, or already appended in an earlier batch, must not come
    # back -- including through `original_plsql`, since compose rewrites the gold it was
    # built from and only that field still names the candidate.
    taken = {(str(r.get("database") or ""), norm(r.get(field)))
             for r in records for field in ("plsql", "original_plsql")
             if norm(r.get(field))}
    provenance = {(entry["database"], entry["gold"]): entry for entry in json.loads(
        (Path(args.candidates) / f"{dialect}_a5_candidates.provenance.json")
        .read_text(encoding="utf-8"))}
    return records, taken, provenance


def harvest(dialect: str, args) -> int:
    """Append builder output already on disk, without running the builder.

    A batch that completed but whose records never reached the dataset -- an interrupted
    driver, or the filename-sorting bug that read the previous run's output -- has already
    been paid for in LLM calls and database time.  This picks it up.
    """
    records, taken, provenance = load_state(dialect, args)
    work = Path(args.work) / dialect
    built: list[dict] = []
    for path in sorted(work.glob(f"{dialect}_a5_*_orchestration_*.json")):
        built.extend(json.loads(path.read_text(encoding="utf-8")))
    added = absorb(records, built, taken, provenance, args.target)
    if added:
        dataset_path(dialect).write_text(
            json.dumps(records, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"[{dialect}] harvested {added} from {len(built)} records on disk "
          f"-> {len(records)}/{args.target}", flush=True)
    return added


def extend(dialect: str, args) -> int:
    if args.harvest_only:
        return harvest(dialect, args)
    harvest(dialect, args)

    records, taken, provenance = load_state(dialect, args)
    if len(records) >= args.target:
        print(f"[{dialect}] already at {len(records)}, nothing to do", flush=True)
        return 0

    pool = json.loads((Path(args.candidates) / f"{dialect}_a5_candidates.json")
                      .read_text(encoding="utf-8"))

    # A candidate the builder already refused is not worth paying for twice, and a resumed
    # run has to skip what earlier runs consumed -- both are the same question, "has this
    # one had its turn", so `tried` answers it and the batch is always cut from what is
    # left.  Without it a rerun re-scans the pool from the front and spends its batches on
    # windows that are already used up.
    tried: set = set(taken)
    # `tried` can only see candidates that *succeeded* -- they are in the file.  A run that
    # was interrupted leaves no trace of the ones the builder refused, and re-offering
    # those is the most expensive way to learn nothing, so a resumed run says how far the
    # pool was already walked.
    tried.update((str(item.get("database") or ""), norm(item.get("plsql")))
                 for item in pool[:args.skip])
    appended, batch_index = 0, 0
    yield_rate = args.first_yield
    while len(records) < args.target and batch_index < args.max_batches:
        wanted = args.target - len(records)
        # Feeding a full batch to collect the last handful wastes a builder run: every
        # candidate is validated against the database and most cost an LLM call, and the
        # surplus is discarded.  Size the batch to the shortfall instead, at the yield the
        # previous batch actually achieved, with half again for variance.
        size = min(args.batch_size, max(args.min_batch, round(wanted / yield_rate * 1.5)))
        candidates = [item for item in pool
                      if (str(item.get("database") or ""), norm(item.get("plsql")))
                      not in tried][:size]
        if not candidates:
            print(f"[{dialect}] candidates exhausted at {len(records)}/{args.target}",
                  flush=True)
            break
        tried.update((str(item.get("database") or ""), norm(item.get("plsql")))
                     for item in candidates)
        batch_index += 1

        built = run_builder(candidates, dialect, args, f"b{batch_index}")
        yield_rate = max(len(built) / len(candidates), 0.15)
        added = absorb(records, built, taken, provenance, args.target)
        appended += added

        dataset_path(dialect).write_text(
            json.dumps(records, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"[{dialect}] after batch b{batch_index}: {len(records)}/{args.target} "
              f"(+{added} this batch, {appended} this run, "
              f"yield {len(built)}/{len(candidates)})", flush=True)

    if len(records) < args.target:
        untried = sum(1 for item in pool
                      if (str(item.get("database") or ""), norm(item.get("plsql")))
                      not in tried)
        print(f"[{dialect}] stopped short: {len(records)}/{args.target} after "
              f"{batch_index} batches, {untried} candidates never tried "
              f"(batch cap {args.max_batches})", flush=True)
    return appended


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--candidates", required=True,
                        help="directory written by extend_datasets.py --emit-a5-candidates")
    parser.add_argument("--builder-root", required=True, type=Path,
                        help="the old repo holding benchmark_generation/")
    parser.add_argument("--dialect", action="append", choices=DIALECTS,
                        help="repeatable; default both")
    parser.add_argument("--target", type=int, default=TARGET,
                        help=f"records the file should reach (default {TARGET})")
    parser.add_argument("--batch-size", type=int, default=BATCH,
                        help=f"most candidates per builder run (default {BATCH}); a batch "
                             "is usually smaller, sized to what the file still needs")
    parser.add_argument("--min-batch", type=int, default=20)
    parser.add_argument("--skip", type=int, default=0,
                        help="treat the first N candidates as already offered to the "
                             "builder; use it to resume past an interrupted run whose "
                             "rejects left no record")
    parser.add_argument("--first-yield", type=float, default=0.66,
                        help="records kept per candidate, for sizing the first batch; "
                             "later batches use what the previous one achieved "
                             "(0.66 measured on the postgres mixed run)")
    parser.add_argument("--max-batches", type=int, default=6)
    parser.add_argument("--harvest-only", action="store_true",
                        help="append builder output already in --work and stop, without "
                             "running the builder")
    parser.add_argument("--variant", default="mixed", choices=("mixed", "compose", "builtin"))
    parser.add_argument("--provider", default="laozhang")
    parser.add_argument("--model", default="ds-pro")
    parser.add_argument("--workers", type=int, default=8)
    parser.add_argument("--base-url", default="", help="overrides LAOZHANG_BASE_URL")
    parser.add_argument("--python", default=sys.executable,
                        help="interpreter for the builder (needs openai, psycopg, oracledb)")
    parser.add_argument("--work", default="/tmp/procarena_a5",
                        help="scratch directory for batch inputs and builder output")
    args = parser.parse_args(argv)

    for dialect in args.dialect or DIALECTS:
        added = extend(dialect, args)
        print(f"[{dialect}] appended {added}", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
