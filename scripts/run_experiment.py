#!/usr/bin/env python3
"""Run one whole experiment: eight scenarios in parallel, then aggregate.

An experiment is one solver, one condition, one dialect, played over every sub-scenario.
Doing that by hand means a shell loop, eight `episode grade` calls, and remembering to
refresh the index afterwards -- and the last of those is the one that gets forgotten, so
the aggregate silently describes the *previous* experiment.  This does all three, and the
aggregation is not a separate step anyone can skip: it runs when the scenarios finish.

    scripts/run_experiment.py --solver solver-pro                   # interact, the default
    scripts/run_experiment.py --solver solver-pro --mode direct     # the single-turn baseline

Re-running the same command resumes: `--resume` is always passed down, so scenarios that
already finished cost nothing and the aggregate is rebuilt from whatever is on disk.

**Ports come from `.env`, not from this file.** `PROCARENA_PG_PORTS` is read and split
evenly across the scenarios, so the same command works on a machine with sixteen
instances and on one with four.  A scenario is never given a port another scenario is
using at the same time -- two episodes on one instance would serialise on
`episodes_per_database` and look like a hung solver.
"""

from __future__ import annotations

import argparse
import json
import math
import os
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from scripts.experiment import name as compose  # noqa: E402

PYTHON = ROOT / ".venv" / "bin" / "python"
SCENARIOS = ("a1", "a2", "a3", "a4", "a5", "b1", "b3", "b4")
EXPERIMENTS = ROOT / "results" / "experiments"


def ports(dialect: str) -> list[str]:
    """The instances this machine actually has, from the environment or `.env`."""
    key = "PROCARENA_ORACLE_PORTS" if dialect == "oracle" else "PROCARENA_PG_PORTS"
    raw = os.environ.get(key, "")
    if not raw:
        for line in (ROOT / ".env").read_text(encoding="utf-8").splitlines():
            if line.startswith(f"{key}="):
                raw = line.partition("=")[2].strip().strip('"').strip("'")
    out: list[str] = []
    for part in raw.split(","):
        part = part.strip()
        if "-" in part and part.replace("-", "").isdigit():
            low, _, high = part.partition("-")
            out += [str(p) for p in range(int(low), int(high) + 1)]
        elif part:
            out.append(part)
    if not out:
        raise SystemExit(f"{key} is empty; no database instance to run against")
    return out


def slices(available: list[str], count: int) -> list[str]:
    """One comma-joined port list per scenario, never overlapping in the same wave.

    With fewer ports than scenarios the extra scenarios get an empty slice and are run in
    a later wave rather than doubled up on someone else's instance.
    """
    per = max(1, len(available) // count)
    return [",".join(available[i * per:(i + 1) * per]) for i in range(count)]


def run(command: list[str], log: Path, env: dict) -> int:
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open("a", encoding="utf-8") as stream:
        stream.write("\n$ " + " ".join(command) + "\n")
        stream.flush()
        return subprocess.run(command, cwd=ROOT, env=env, stdout=stream,
                              stderr=subprocess.STDOUT).returncode


def play(scenario: str, exp: str, port: str, args, logs: Path) -> dict:
    """One scenario: play it, then grade it.  Never raises -- a failure is a result."""
    env = dict(os.environ)
    if port:
        env["PROCARENA_PG_PORTS" if args.dialect != "oracle"
            else "PROCARENA_ORACLE_PORTS"] = port
    prefix = [str(PYTHON), "-m", "procarena.cli", "episode"]
    common = ["--run", f"{exp}/{scenario}", "--run-root", "experiments",
              "--solver-model", args.solver, "--solver-effort", args.effort,
              "--workers", str(args.workers), "--resume"]
    if args.mode == "direct":
        command = prefix + ["single", "--single-run",
                            f"{args.single_corpus}-{scenario}",
                            "--tools", "off", *common]
    else:
        # The four harness roles are named on the command line rather than left to
        # `.env`, so the manifest records what this experiment actually ran on and not
        # what the file happened to say that day.
        command = prefix + ["run", "--multi-run", f"{args.corpus}-{scenario}",
                            "--fallback", args.fallback, "--budget", "on",
                            "--budget-base", str(args.budget_base),
                            "--budget-patience", str(args.budget_patience),
                            "--simulator-model", args.harness,
                            "--selector-model", args.harness,
                            "--fallback-model", args.harness,
                            "--loc-model", args.harness, *common]

    started = time.time()
    log = logs / f"{scenario}.log"
    code = run(command, log, env)
    if code:
        return {"scenario": scenario, "ok": False, "stage": "run", "code": code,
                "seconds": round(time.time() - started, 1)}
    code = run(prefix + ["grade", "--run", f"{exp}/{scenario}",
                         "--run-root", "experiments",
                         "--workers", str(args.grade_workers)], log, env)
    return {"scenario": scenario, "ok": not code,
            "stage": "" if not code else "grade", "code": code,
            "seconds": round(time.time() - started, 1)}


# --- the aggregate ---------------------------------------------------------------------

def wilson(passed: int, total: int) -> tuple[float, float]:
    if not total:
        return (0.0, 0.0)
    z, p = 1.959964, passed / total
    centre = (p + z * z / (2 * total)) / (1 + z * z / total)
    half = (z * math.sqrt(p * (1 - p) / total + z * z / (4 * total * total))) \
        / (1 + z * z / total)
    return (max(0.0, centre - half), min(1.0, centre + half))


def paired_single(folder: Path, corpus: str, scenario: str) -> dict[str, bool]:
    """Each played task's *parent* single-turn verdict, read through the recorded
    provenance rather than by assuming the ids match."""
    out: dict[str, bool] = {}
    source = ROOT / "results" / "multiturn" / f"{corpus}-{scenario}" / "tasks"
    if not source.is_dir():
        return out
    for task in sorted((folder / "tasks").iterdir()) if (folder / "tasks").is_dir() else []:
        manifest = source / task.name / "task.json"
        if not manifest.is_file():
            continue
        block = json.loads(manifest.read_text(encoding="utf-8")).get("multi_turn") or {}
        grade = (ROOT / "results" / "singleturn" / block.get("single_run", "") / "tasks"
                 / block.get("single_task", "") / "evaluation" / "grade.json")
        if grade.is_file():
            out[task.name] = bool(json.loads(grade.read_text(encoding="utf-8"))
                                  .get("correct"))
    return out


def aggregate(exp: str, args, outcomes: list[dict]) -> dict:
    """Read the eight runs back off disk and write the experiment's own summary.

    Deliberately reads the runs rather than accumulating as it goes: a resumed experiment
    must produce the same aggregate as one that ran start to finish, and only the files
    can give that.
    """
    base = EXPERIMENTS / exp
    rows, totals = [], [0, 0, 0]
    for scenario in SCENARIOS:
        folder = base / scenario
        grades = folder / "grades.json"
        if not grades.is_file():
            rows.append({"scenario": scenario, "tasks": 0, "passed": 0, "missing": True})
            continue
        results = json.loads(grades.read_text(encoding="utf-8")).get("results") or []
        multi = {r["task_id"]: bool(r.get("correct")) for r in results}
        passed, tasks = sum(multi.values()), len(multi)
        low, high = wilson(passed, tasks)
        row = {"scenario": scenario, "tasks": tasks, "passed": passed,
               "ex": round(passed / tasks, 6) if tasks else 0.0,
               "wilson_95": [round(low, 6), round(high, 6)],
               "recovered": sum(int(r.get("recovered") or 0) for r in results),
               "oracle_size": sum(int(r.get("oracle_size") or 0) for r in results)}
        if args.mode != "direct":
            single = paired_single(folder, args.corpus, scenario)
            shared = [t for t in multi if t in single]
            if shared:
                row["paired_singleturn_ex"] = round(
                    sum(single[t] for t in shared) / len(shared), 6)
        totals[0] += passed
        totals[1] += tasks
        rows.append(row)
    low, high = wilson(totals[0], totals[1])

    record = {"experiment": exp, "mode": args.mode, "solver": args.solver,
              "dialect": args.dialect, "corpus": args.corpus,
              "finished": time.strftime("%Y-%m-%d %H:%M:%S"),
              "scenarios": rows, "outcomes": outcomes,
              "total": {"tasks": totals[1], "passed": totals[0],
                        "ex": round(totals[0] / totals[1], 6) if totals[1] else 0.0,
                        "wilson_95": [round(low, 6), round(high, 6)]}}
    (base / "experiment.json").write_text(json.dumps(record, indent=2) + "\n",
                                          encoding="utf-8")

    lines = [f"# {exp}", "",
             f"solver `{args.solver}` · mode `{args.mode}` · dialect `{args.dialect}`",
             ""]
    missing = [r["scenario"] for r in rows if r.get("missing")]
    if missing:
        lines += [f"> **Incomplete: {', '.join(missing)} produced no grades.** The total "
                  f"below is over the scenarios that finished, not over the benchmark.",
                  ""]
    head = "| scenario | tasks | passed | EX | 95% CI |"
    if args.mode != "direct":
        head += " paired single-turn EX | delta |"
    lines += [head, "|" + "---|" * (head.count("|") - 1)]
    for row in rows:
        if row.get("missing"):
            lines.append(f"| {row['scenario']} | — | — | *not graded* | | |")
            continue
        line = (f"| {row['scenario']} | {row['tasks']} | {row['passed']} | "
                f"{100 * row['ex']:.1f}% | "
                f"[{100 * row['wilson_95'][0]:.0f}%, {100 * row['wilson_95'][1]:.0f}%] |")
        if args.mode != "direct":
            paired = row.get("paired_singleturn_ex")
            line += (f" {100 * paired:.1f}% | {100 * (row['ex'] - paired):+.1f}pp |"
                     if paired is not None else " — | — |")
        lines.append(line)
    total = record["total"]
    line = (f"| **total** | **{total['tasks']}** | **{total['passed']}** | "
            f"**{100 * total['ex']:.1f}%** | "
            f"[{100 * total['wilson_95'][0]:.0f}%, {100 * total['wilson_95'][1]:.0f}%] |")
    lines.append(line + (" | |" if args.mode != "direct" else ""))
    (base / "summary.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    return record


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--solver", required=True, help="the system under test")
    parser.add_argument("--mode", choices=("interact", "direct"), default="interact")
    parser.add_argument("--dialect", default="postgres")
    parser.add_argument("--corpus", default="mtf",
                        help="multi-turn run prefix, i.e. results/multiturn/<this>-<sc>")
    parser.add_argument("--single-corpus", default="filtered",
                        help="single-turn run prefix, i.e. results/singleturn/<this>-<sc>")
    parser.add_argument("--effort", default="high")
    parser.add_argument("--harness", default="ds-flash",
                        help="simulator / selector / fallback / loc all run on this")
    parser.add_argument("--fallback", default="loc")
    parser.add_argument("--budget-base", type=float, default=6)
    parser.add_argument("--budget-patience", type=float, default=3)
    parser.add_argument("--workers", type=int, default=8, help="episodes in parallel")
    parser.add_argument("--grade-workers", type=int, default=8)
    parser.add_argument("--scenario", action="append", default=[],
                        help="restrict to these; repeatable")
    parser.add_argument("--name", default="",
                        help="reuse an existing experiment name (resumes it)")
    parser.add_argument("--aggregate-only", action="store_true",
                        help="skip the runs, just rebuild summary.md / experiment.json")
    args = parser.parse_args()

    wanted = tuple(args.scenario) or SCENARIOS
    exp = args.name or str(compose(
        dialect=args.dialect, solver=args.solver,
        environment=args.mode != "direct", ask_user=args.mode != "direct",
        fallback=args.fallback if args.mode != "direct" else "off",
        budget=args.mode != "direct",
        base=args.budget_base, patience=args.budget_patience))
    logs = EXPERIMENTS / exp / "_logs"
    outcomes: list[dict] = []

    if not args.aggregate_only:
        # Direct mode needs the instances too, contrary to what the `--tools off` name
        # suggests: `pipeline._one` opens a session for every episode whether or not the
        # solver is handed the tools, and `episode grade` is pure database work whose lock
        # is one semaphore per *endpoint*.  Leaving the slice empty let all eight
        # scenarios see all sixteen ports with no cross-process coordination, so two
        # graders could land on one database -- which grade.py's own docstring says
        # blocks them on the same rows.
        available = ports(args.dialect)
        share = slices(available, len(wanted)) if available else [""] * len(wanted)
        print(f"experiment  {exp}")
        print(f"scenarios   {len(wanted)}  ({', '.join(wanted)})")
        print(f"instances   {len(available) or 'none needed'}"
              + (f"  ->  {share[0]} … per scenario" if available else ""))
        print(f"workers     {args.workers} per scenario\n", flush=True)
        with ThreadPoolExecutor(max_workers=len(wanted)) as pool:
            outcomes = list(pool.map(
                lambda pair: play(pair[0], exp, pair[1], args, logs),
                zip(wanted, share)))
        for item in outcomes:
            mark = "ok  " if item["ok"] else "FAIL"
            print(f"  {mark} {item['scenario']:4s} {item['seconds'] / 60:6.1f} min"
                  + ("" if item["ok"] else f"  ({item['stage']} exited {item['code']}; "
                                           f"see {logs / (item['scenario'] + '.log')})"))

    record = aggregate(exp, args, outcomes)
    print("\n" + (EXPERIMENTS / exp / "summary.md").read_text(encoding="utf-8"))
    subprocess.run([str(PYTHON), "scripts/experiment_index.py"], cwd=ROOT)
    return 0 if all(o["ok"] for o in outcomes) or not outcomes else 1


if __name__ == "__main__":
    raise SystemExit(main())
