"""Command line for ProcArena, one group per construction stage.

    python -m procarena.cli base   build  --dialect postgres --limit 3 --run pg27
    python -m procarena.cli base   verify --run pg27
    python -m procarena.cli base   report --run pg27
    python -m procarena.cli single build  --base-run pg27 --run st01
    python -m procarena.cli single verify --run st01
    python -m procarena.cli single check-b2 --run st01
    python -m procarena.cli single report --run st01
    python -m procarena.cli multi  build  --single-run st01 --run mt01
    python -m procarena.cli multi  verify --run mt01
    python -m procarena.cli multi  report --run mt01
    python -m procarena.cli multi  tier   --run mt01 --drop contradiction --into mt01-z0
    python -m procarena.cli episode run    --multi-run mtf-b1 --run ep01
    python -m procarena.cli episode single --single-run filtered-b1 --run sp01
    python -m procarena.cli episode grade  --run ep01
    python -m procarena.cli check-db --dialect postgres --limit 5

`base build` is the pipeline of docs/base-task-build-design.md; `single build` is the one
in docs/single-turn-task-build-design.md and consumes a finished base run.  Each stage's
artefacts land under `results/<stage>/<run>/`, so which stage produced a file is a
question the path answers.

Both `verify` commands ask the same question of their own stage: is what this run produced
gradable at all?  For base tasks that is the gold replaying identically against itself; for
single-turn tasks it is the reference submission -- the gold, or B3's reference diff --
passing the task's own grading criterion.  `check-db` exercises only the execution
backend, so a database problem can be found without spending a cent.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

from .common.config import (BASE_RESULTS, DIALECTS, EPISODE_RESULTS, FLASH,
                            MULTI_RESULTS, PRICES, PRO, PROBE_RESULTS, RESULTS,
                            SCENARIOS, SINGLE_RESULTS, Config)
from .common.corpus import Task, select
from .common.db import backend


def _add_selection(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--dialect", action="append", choices=DIALECTS,
                        help="repeatable; default both")
    parser.add_argument("--scenario", action="append", choices=SCENARIOS,
                        help="repeatable; default all nine")
    parser.add_argument("--limit", type=int,
                        help="records per (dialect, scenario) pair")
    parser.add_argument("--offset", type=int, default=0,
                        help="skip this many records in each file first")
    parser.add_argument("--task", action="append",
                        help="repeatable explicit task id, e.g. postgres_a2_007")


def _tasks(args) -> list[Task]:
    chosen = select(dialects=tuple(args.dialect or DIALECTS),
                    scenarios=tuple(args.scenario or SCENARIOS),
                    limit=args.limit, offset=args.offset)
    if args.task:
        wanted = set(args.task)
        everything = select(dialects=DIALECTS, scenarios=SCENARIOS)
        chosen = [task for task in everything if task.task_id in wanted]
        missing = wanted - {task.task_id for task in chosen}
        if missing:
            raise SystemExit(f"unknown task id(s): {', '.join(sorted(missing))}")
    if not chosen:
        raise SystemExit("selection matched no tasks")
    return chosen


def _config(args, root) -> Config:
    config = Config.from_env()
    if getattr(args, "model", None):
        config.model = args.model
    if getattr(args, "screen_model", None):
        config.screen_model = args.screen_model
    for name in ("rounds", "max_round_attempts", "max_calls", "min_calls",
                 "min_distinct_states", "max_call_attempts", "workers",
                 "a3_demo_calls", "a4_max_slot_share", "a4_target_slots",
                 "b1_anchor", "b3_mutations",
                 "b4_hole_modes", "b4_max_hole_share", "b4_min_hole_share",
                 "b4_min_statements", "material_retries",
                 "prompt_variant", "prompt_budget_chars",
                 "jargon", "mask", "contradict",
                 "max_perturbation_share", "mask_marking", "announce",
                 "knowledge_kinds", "knowledge_mix", "commonsense_cap", "reasoning_cap",
                 "contradiction_mix", "contradiction_kind",
                 "b2_degradations", "b2_min_slowdown", "b2_min_speedup", "b2_criterion",
                 "b2_scale_rows", "b2_scale_budget", "b2_repeats",
                 "b2_require_separation"):
        value = getattr(args, name, None)
        if value is not None:
            setattr(config, name, value)
    config.jargon_guess_gate = bool(getattr(args, "jargon_guess_gate", False))
    if getattr(args, "knowledge_additive", False):
        config.knowledge_additive = True
    if getattr(args, "no_commonsense_probe", False):
        config.commonsense_probe = False
    if getattr(args, "no_reasoning_probe", False):
        config.reasoning_probe = False
    if getattr(args, "no_env_schema", False):
        config.env_schema = False
    if getattr(args, "no_requirements", False):
        config.build_requirements = False
    config.cache = bool(getattr(args, "cache", False))
    config.verify_gold = bool(getattr(args, "verify_gold", False))
    if getattr(args, "no_c2_roundtrip", False):
        config.c2_roundtrip = False
    config.c2_compile_source = bool(getattr(args, "c2_compile_source", False))
    for name in ("solver_model", "solver_effort", "max_steps", "episode_timeout",
                 "selector_options", "simulator_model", "selector_model",
                 "fallback_model", "loc_model", "loc_mode",
                 "sample_rows_max", "episodes_per_database",
                 "budget_base", "budget_per_entry", "budget_patience",
                 "budget_limit", "budget_rounding", "tool_costs"):
        value = getattr(args, name, None)
        if value is not None:
            setattr(config, name, value)
    if getattr(args, "budget", None) is not None:
        config.budget = args.budget == "on"
    if getattr(args, "gate", None) is not None:
        config.gate = args.gate == "on"
    if getattr(args, "fallback", None) is not None:
        # `on` was the flag when there was one fallback and it was F3. Kept, so a script
        # or a shell history from before this split still means what it meant.
        config.fallback = {"on": "gold"}.get(args.fallback, args.fallback)
    if getattr(args, "selector", None) is not None:
        config.selector = args.selector == "on"
    if getattr(args, "tools", None) is not None:
        config.environment = args.tools == "on"
    if getattr(args, "ask", None) is not None:
        config.ask_user = args.ask == "on"
    config.base_run = getattr(args, "base_run", "") or ""
    config.single_run = getattr(args, "single_run", "") or ""
    config.multi_run = getattr(args, "multi_run", "") or ""
    # `--run-root` moves a run out of its stage's default directory, which is what lets
    # an experiment own a folder of its own (see results/experiments/README.md).  The
    # stage default stays the default: an omitted flag changes nothing.
    override = getattr(args, "run_root", "") or ""
    config.run_dir = (RESULTS / override if override else root) / args.run
    return config


def _episode_dir(args, name: str = "") -> Path:
    """Where an episode run lives, honouring `--run-root`.

    Four commands resolve this and each had its own `EPISODE_RESULTS / args.run`, so
    `--run-root` reached `episode run` and not `episode grade` -- which fails only after
    the episodes have been played and paid for.  One function, used by all of them.
    """
    override = getattr(args, "run_root", "") or ""
    root = RESULTS / override if override else EPISODE_RESULTS
    return root / (name or args.run)


def _models(config: Config, *names) -> str:
    """Resolve the run's models before anything is spent, and say where each one went.

    The registry is permissive by design -- a name it does not know is passed through as a
    raw vendor id, which lets a vendor model id and a registered alias sit
    in the same command.  The price of that is that a typo looks exactly like a vendor id,
    so it is caught here rather than minutes later from inside a worker thread.
    """
    from .common.llm import Client

    return Client(config).describe(Client(config).preflight(names))


# --- base ----------------------------------------------------------------------------

def command_base_build(args) -> int:
    from .base import report as reporting
    from .base.pipeline import build
    from .common.runner import Run

    config = _config(args, BASE_RESULTS)
    tasks = _tasks(args)

    dialects = sorted({task.dialect for task in tasks})
    for dialect in dialects:
        # One reachability check per dialect, before the pool starts: a wrong password
        # should cost one clear error, not 27 identical ones from inside worker threads.
        backend(dialect).preflight(
            next(task.database for task in tasks if task.dialect == dialect))

    run = Run(config, tasks, build_fn=build, stage="base")
    run.manifest({"started": time.strftime("%Y-%m-%d %H:%M:%S")})
    print(f"run       {config.run_dir}")
    print(f"tasks     {len(tasks)}  ({', '.join(dialects)})")
    print(f"models    {_models(config, config.model, config.screen_model)}")
    print(f"workers   {config.workers}  (provider in-flight cap "
          f"{config.max_inflight})\n", flush=True)

    outcomes = run.execute(resume=args.resume)
    summary = reporting.build(config.run_dir, run.ledger.snapshot())
    print("\n" + reporting.render(summary))
    return 0 if any(o.ok for o in outcomes) or not outcomes else 1


def command_base_verify(args) -> int:
    from .common import ex

    config = _config(args, BASE_RESULTS)
    paths = sorted((config.run_dir / "tasks").glob("*.json"))
    if not paths:
        raise SystemExit(f"no finished tasks in {config.run_dir / 'tasks'}")

    index = {task.task_id: task for task in select()}
    failures = []
    for path in paths:
        payload = json.loads(path.read_text(encoding="utf-8"))
        block = payload["base_task"]
        task = index[block["task_id"]]
        result = ex.self_check(task, payload["modified_plsql"], payload["calls"],
                               statement_timeout_ms=config.statement_timeout_ms)
        distinct = len(set(result.gold_states))
        print(f"{'ok ' if result.correct else 'FAIL'} {block['task_id']:22s} "
              f"calls={len(payload['calls'])} distinct_states={distinct} {result.reason}")
        if not result.correct:
            failures.append((block["task_id"], result.reason))
        elif distinct < len(payload["calls"]):
            failures.append((block["task_id"],
                             f"replay produced {distinct} distinct states for "
                             f"{len(payload['calls'])} calls"))

    _cleanup()
    print(f"\n{len(paths) - len(failures)}/{len(paths)} base tasks are gradable "
          "(gold replays identically and every call moves the state)")
    for task_id, reason in failures:
        print(f"  FAIL {task_id}: {reason}")
    return 1 if failures else 0


def command_base_report(args) -> int:
    from .base import report as reporting

    run_dir = BASE_RESULTS / args.run
    if not run_dir.is_dir():
        raise SystemExit(f"no such run: {run_dir}")
    print(reporting.render(reporting.build(run_dir)))
    return 0


# --- single --------------------------------------------------------------------------

def command_single_build(args) -> int:
    from .common.runner import Run
    from .single import basetasks, pipeline
    from .single import report as reporting

    config = _config(args, SINGLE_RESULTS)
    if not config.base_run:
        raise SystemExit("--base-run is required: which results/base/<run> to build from")

    tasks = basetasks.load(
        config.base_run,
        task_ids=set(args.task) if args.task else None,
        scenarios=tuple(args.scenario) if args.scenario else None,
        dialects=tuple(args.dialect) if args.dialect else None)
    if args.limit:
        kept: dict = {}
        chosen = []
        for task in tasks:
            seen = kept.get(task.scenario, 0)
            if seen < args.limit:
                kept[task.scenario] = seen + 1
                chosen.append(task)
        tasks = chosen
    if not tasks:
        raise SystemExit("selection matched no base tasks")

    for dialect in sorted({task.dialect for task in tasks}):
        backend(dialect).preflight(
            next(task.database for task in tasks if task.dialect == dialect))

    run = Run(config, tasks, build_fn=pipeline.build, write_fn=pipeline.write,
              stage="singleturn")
    run.manifest({"started": time.strftime("%Y-%m-%d %H:%M:%S"),
                  "base_run": config.base_run})
    print(f"run       {config.run_dir}")
    print(f"from      {BASE_RESULTS / config.base_run}")
    print(f"tasks     {len(tasks)}")
    print(f"models    {_models(config, config.model, config.screen_model)}")
    print(f"workers   {config.workers}\n", flush=True)

    outcomes = run.execute(resume=args.resume)
    summary = reporting.build(config.run_dir, run.ledger.snapshot())
    print("\n" + reporting.render(summary))
    return 0 if any(o.ok for o in outcomes) or not outcomes else 1


def command_single_verify(args) -> int:
    """Submit the reference answer to every task and check its own criterion passes."""
    from .episode import grade as grade_module
    from .single import grading
    from .single import report as reporting

    config = _config(args, SINGLE_RESULTS)
    records = reporting.tasks(config.run_dir)
    if not records:
        raise SystemExit(f"no finished tasks in {config.run_dir / 'tasks'}")

    # Same shape as `episode grade`: verification is pure database work, and two tasks may
    # run at once unless they would touch one database on one instance.
    from concurrent.futures import ThreadPoolExecutor

    lock_for = grade_module._locks()

    def verify(record) -> tuple:
        task_id = record["task_id"]
        folder = config.run_dir / "tasks" / task_id
        materials = {material["file"]: (folder / material["file"]).read_text(
            encoding="utf-8") for material in record.get("materials") or []}
        submission = grading.reference_submission(record)
        if submission is None:
            return (task_id, None, "no reference submission was stored")
        context = record.get("db_context") or {}
        held = lock_for(_verify_endpoint(context))
        with held:
            result = grading.grade(record, submission, materials,
                                   statement_timeout_ms=config.statement_timeout_ms)
        return (task_id, result, "")

    with ThreadPoolExecutor(max_workers=max(1, args.workers)) as pool:
        outcomes = list(pool.map(verify, records))

    failures = []
    for record, (task_id, result, missing) in zip(records, outcomes):
        if result is None:
            failures.append((task_id, missing))
            print(f"FAIL {task_id:22s} no reference submission")
            continue
        checks = " ".join(f"{name}={'ok' if value else 'FAIL'}"
                          for name, value in result.checks.items())
        print(f"{'ok ' if result.correct else 'FAIL'} {task_id:22s} "
              f"{(record.get('grading') or {}).get('submission', '?'):9s} {checks} "
              f"{_metrics_line(result.metrics)}{result.reason}")
        if not result.correct:
            failures.append((task_id, result.reason))

    _cleanup()
    print(f"\n{len(records) - len(failures)}/{len(records)} single-turn tasks are "
          "gradable (the reference submission passes the task's own criterion)")
    for task_id, reason in failures:
        print(f"  FAIL {task_id}: {reason}")
    return 1 if failures else 0


def command_single_check_b1(args) -> int:
    """Design open item 4, as a command so it can be re-run against any single-turn run."""
    from .single import b1coverage

    config = _config(args, SINGLE_RESULTS)
    results = b1coverage.check(config.run_dir)
    if not results:
        raise SystemExit(f"no B1 tasks in {config.run_dir / 'tasks'}")

    for item in results:
        print(f"{'ok ' if item.ok else 'GAP '} {item.task_id:22s} "
              f"introduced={item.introduced:3d} unmentioned={len(item.unmentioned):2d} "
              f"diff_lines={item.diff_lines:3d} ticket={item.ticket_chars} chars")
        if item.unmentioned:
            print(f"     never named in the ticket: {', '.join(item.unmentioned)}")

    gaps = sum(len(item.unmentioned) for item in results)
    print(f"\n{sum(1 for item in results if item.ok)}/{len(results)} B1 change requests "
          f"name every value their gold introduces ({gaps} unmentioned in total)")
    print("This proxy catches omission, not reordering: read the tickets too.")
    return 1 if gaps else 0


def command_single_check_b2(args) -> int:
    """Does every B2 task reject its own slow version and accept its gold?"""
    from .single import b2check

    config = _config(args, SINGLE_RESULTS)
    results = b2check.check(config.run_dir, statement_timeout_ms=config.statement_timeout_ms)
    if not results:
        raise SystemExit(f"no B2 tasks in {config.run_dir / 'tasks'}")

    for item in results:
        slow, gold = item.metrics.get("baseline") or {}, item.metrics.get("gold") or {}
        print(f"{'ok ' if item.ok else 'BAD'} {item.task_id:22s} "
              f"baseline={'FAIL' if item.baseline_failed else 'passed'} "
              f"(speedup {slow.get('speedup_vs_baseline', '?')}x) "
              f"gold={'ok' if item.gold_passed else 'FAIL'} "
              f"(speedup {gold.get('speedup_vs_baseline', '?')}x, "
              f"{gold.get('measure', 'work')} {gold.get('work_ratio_vs_baseline', '?')}x, "
              f"score_v1 {gold.get('score_v1', '?')})")
        if not item.baseline_failed:
            print(f"     the slow version passed its own task: {item.baseline_reason}")
        if not item.gold_passed:
            print(f"     the gold failed: {item.gold_reason}")

    _cleanup()
    good = sum(1 for item in results if item.ok)
    print(f"\n{good}/{len(results)} B2 tasks reject their slow version and accept their gold")
    return 0 if good == len(results) else 1


def _metrics_line(metrics: dict) -> str:
    if not metrics:
        return ""
    return (f"speedup={metrics.get('speedup_vs_baseline')}x "
            f"{metrics.get('measure', 'work')}={metrics.get('work_ratio_vs_baseline')}x "
            f"score_v1={metrics.get('score_v1')} scale={metrics.get('scale_rows')} ")


def command_single_report(args) -> int:
    from .single import report as reporting

    run_dir = SINGLE_RESULTS / args.run
    if not run_dir.is_dir():
        raise SystemExit(f"no such run: {run_dir}")
    print(reporting.render(reporting.build(run_dir)))
    return 0


# --- multi ---------------------------------------------------------------------------

def command_multi_build(args) -> int:
    from .common.runner import Run
    from .multi import pipeline, singleturn
    from .multi import report as reporting

    config = _config(args, MULTI_RESULTS)
    if not config.single_run:
        raise SystemExit("--single-run is required: which results/singleturn/<run> to "
                         "perturb")

    tasks = singleturn.load(
        config.single_run,
        task_ids=set(args.task) if args.task else None,
        scenarios=tuple(args.scenario) if args.scenario else None,
        dialects=tuple(args.dialect) if args.dialect else None)
    if args.limit:
        kept: dict = {}
        chosen = []
        for task in tasks:
            seen = kept.get(task.scenario, 0)
            if seen < args.limit:
                kept[task.scenario] = seen + 1
                chosen.append(task)
        tasks = chosen
    if not tasks:
        raise SystemExit("selection matched no single-turn tasks")

    run = Run(config, tasks, build_fn=pipeline.build, write_fn=pipeline.write,
              stage="multiturn")
    run.manifest({"started": time.strftime("%Y-%m-%d %H:%M:%S"),
                  "single_run": config.single_run})
    print(f"run       {config.run_dir}")
    print(f"from      {SINGLE_RESULTS / config.single_run}")
    print(f"tasks     {len(tasks)}")
    print(f"models    {_models(config, config.model, config.screen_model)}")
    print(f"counts    x={args.jargon if args.jargon is not None else 'per profile'} "
          f"y={args.mask if args.mask is not None else 'per profile'} "
          f"z={args.contradict if args.contradict is not None else 'per profile'}")
    print(f"workers   {config.workers}\n", flush=True)

    outcomes = run.execute(resume=args.resume)
    summary = reporting.build(config.run_dir, run.ledger.snapshot())
    print("\n" + reporting.render(summary))
    return 0 if any(o.ok for o in outcomes) or not outcomes else 1


def command_multi_verify(args) -> int:
    """This stage's version of "is what this run produced usable at all?"

    Three checks, and the first is independent of the build: it reads the emitted files
    and the single-turn run they name, rather than trusting `revert_verified`.
    """
    import json as _json

    from .common import edits as _edits
    from .multi import profiles, singleturn
    from .multi import report as reporting
    from .multi import tier as tiering
    from .multi.oracle import InvalidEntry, from_record, validate_all
    from .single import grading

    config = _config(args, MULTI_RESULTS)
    records = reporting.tasks(config.run_dir)
    if not records:
        raise SystemExit(f"no finished tasks in {config.run_dir / 'tasks'}")

    single_run = (records[0].get("multi_turn") or {}).get("single_run", "")
    parents = {task.task_id: task for task in singleturn.load(single_run)}
    failures = []
    for record in records:
        task_id = record["task_id"]
        folder = config.run_dir / "tasks" / task_id
        parent = parents.get(task_id)
        checks, reason = {}, ""

        shipped = {"prompt": record["multiturn_prompt"]}
        for material in record.get("materials") or []:
            shipped[material["file"]] = (folder / material["file"]).read_text(
                encoding="utf-8")

        # 1. Reversion, from the files rather than from the build's own verdict.  Newest
        #    layer first, exactly as P4 does it.
        restored = dict(shipped)
        log = _json.loads((folder / "edits.json").read_text(encoding="utf-8"))["layers"]
        for layer in reversed(log):
            for name in list(restored):
                items = tiering._edits_of(layer, name)
                if items:
                    restored[name] = _edits.revert(restored[name], items)
        if parent is None:
            checks["revert"] = False
            reason = f"the single-turn parent {single_run}/{task_id} is missing"
        else:
            originals = {"prompt": parent.prompt, **parent.materials}
            wrong = [name for name, text in restored.items()
                     if originals.get(name) != text]
            checks["revert"] = not wrong
            reason = reason or ("" if not wrong
                                else f"did not revert: {', '.join(wrong)}")

        # 2. The oracle is well-formed, and every entry can claim to be load-bearing.
        try:
            profile = profiles.profile(record["scenario"],
                                       (record.get("multi_turn") or {}).get("variant", ""))
            validate_all([from_record(entry) for entry in record.get("oracle") or []],
                         claims_declared=len(profile.claims))
            checks["oracle"] = bool(record.get("oracle"))
            reason = reason or ("" if checks["oracle"] else "the oracle is empty")
        except (InvalidEntry, KeyError) as error:
            checks["oracle"] = False
            reason = reason or str(error)

        # 3. The single-turn grading criterion still passes, on the artifacts the solver
        #    is actually handed -- nothing that affects it was allowed to move.
        materials = {name: text for name, text in shipped.items() if name != "prompt"}
        submission = (grading.reference_submission(
            {**record, "single_turn": {"hidden": parent.hidden}}) if parent else None)
        if submission is None:
            checks["gradable"] = False
            reason = reason or "no reference submission could be reconstructed"
        else:
            result = grading.grade(record, submission, materials,
                                   statement_timeout_ms=config.statement_timeout_ms)
            checks["gradable"] = result.correct
            reason = reason or ("" if result.correct else result.reason)

        ok = all(checks.values())
        print(f"{'ok ' if ok else 'FAIL'} {task_id:22s} "
              + " ".join(f"{k}={'ok' if v else 'FAIL'}" for k, v in checks.items())
              + f" oracle={len(record.get('oracle') or [])} {reason[:80]}")
        if not ok:
            failures.append((task_id, reason))

    _cleanup()
    print(f"\n{len(records) - len(failures)}/{len(records)} multi-turn tasks are usable "
          "(they revert to their single-turn parent, their oracle is well-formed, and "
          "the reference submission still passes)")
    for task_id, reason in failures:
        print(f"  FAIL {task_id}: {reason}")
    return 1 if failures else 0


def command_multi_tier(args) -> int:
    from .multi import tier as tiering

    run_dir = MULTI_RESULTS / args.run
    if not run_dir.is_dir():
        raise SystemExit(f"no such run: {run_dir}")
    into = MULTI_RESULTS / (args.into or f"{args.run}-{tiering.NAMES[args.drop]}")
    results = tiering.derive(run_dir, into, args.drop)
    for item in results:
        print(f"ok  {item['task_id']:22s} dropped {item['dropped']}* "
              f"-> {item['entries']} oracle entr{'y' if item['entries'] == 1 else 'ies'}")
    print(f"\n{len(results)} task(s) written to {into}, tier "
          f"{tiering.NAMES[args.drop]}. No model call, no database.")
    return 0


def command_multi_requirements(args) -> int:
    """Fill in the requirement inventory of a run that was built before P5 existed.

    **In place, and only additive.**  The prompt, the materials and the oracle are the
    task's identity: an episode run refers to this corpus by name and a comparison points
    at that name.  Deriving `mt02r` would leave every existing result pointing at a
    corpus that no longer matches the one being run, so the field is added to the record
    it belongs to and nothing already measured moves.
    """
    import json as _json
    from concurrent.futures import ThreadPoolExecutor, as_completed

    from .common.journal import Journal
    from .common.llm import Client, Ledger
    from .multi import report as reporting
    from .multi import requirements as req_module, singleturn
    from .multi.oracle import from_record

    WROTE = ("ok", "partial", "kept")

    config = _config(args, MULTI_RESULTS)
    if args.model:
        config.p5_model = args.model
    records = reporting.tasks(config.run_dir)
    if not records:
        raise SystemExit(f"no finished tasks in {config.run_dir / 'tasks'}")
    if args.task:
        wanted = set(args.task)
        records = [item for item in records if item["task_id"] in wanted]

    single_run = (records[0].get("multi_turn") or {}).get("single_run", "")
    parents = {task.task_id: task for task in singleturn.load(single_run)}
    ledger = Ledger()
    client = Client(config, ledger, role="simulator")

    print(f"run       {config.run_dir}")
    print(f"parents   {SINGLE_RESULTS / single_run}")
    print(f"tasks     {len(records)}")
    print(f"model     {config.p5_model}/{config.p5_effort}\n", flush=True)

    def one(record: dict) -> tuple[str, dict]:
        task_id = record["task_id"]
        if args.resume and record.get("requirements"):
            return task_id, {"status": "kept", "count": len(record["requirements"]),
                             "disabled": sum(1 for item in record["requirements"]
                                             if item.get("covers"))}
        parent = parents.get(task_id)
        if parent is None:
            return task_id, {"status": "no_parent", "count": 0}

        folder = config.run_dir / "tasks" / task_id
        shipped = {"prompt": record["multiturn_prompt"]}
        for material in record.get("materials") or []:
            shipped[material["file"]] = (folder / material["file"]).read_text(
                encoding="utf-8")
        entries = [from_record(item) for item in record.get("oracle") or []]
        journal = Journal(config.run_dir / "trace" / f"{task_id}.jsonl")
        inventory, meta = req_module.build_inventory(
            parent, shipped, entries, client=client, config=config, journal=journal)

        record["requirements"] = [item.as_record() for item in inventory]
        record.setdefault("multi_turn", {})["requirements"] = {
            **meta, "disabled": sum(1 for item in inventory if item.covers),
            "backfilled": True}
        (folder / "task.json").write_text(
            _json.dumps(record, ensure_ascii=False, indent=2), encoding="utf-8")
        return task_id, record["multi_turn"]["requirements"]

    results = []
    with ThreadPoolExecutor(max_workers=max(1, config.workers)) as pool:
        futures = [pool.submit(one, record) for record in records]
        for future in as_completed(futures):
            task_id, meta = future.result()
            results.append((task_id, meta))
            print(f"  {'ok  ' if meta['status'] in WROTE else 'FAIL'} "
                  f"{task_id:22s} {meta['status']:10s} items={meta.get('count', 0)} "
                  f"disabled={meta.get('disabled', 0)} {meta.get('detail', '')[:60]}",
                  flush=True)

    # `partial` is a success: the lint dropped an item and the rest were written. It is
    # reported separately because the count is worth watching, not because it is a failure.
    written = [meta for _, meta in results if meta["status"] in WROTE]
    items = sum(meta.get("count", 0) for meta in written)
    disabled = sum(meta.get("disabled", 0) for meta in written)
    dropped = sum(meta.get("dropped", 0) for meta in written)
    print(f"\n{len(written)}/{len(results)} task(s) have an inventory: {items} item(s), "
          f"{disabled} of them disabled by an oracle entry that already answers them, "
          f"{dropped} more dropped by the leak lint.")
    print(f"cost      ${ledger.snapshot()['cost_usd']}")
    return 0 if len(written) == len(results) else 1


def command_multi_report(args) -> int:
    from .multi import report as reporting

    run_dir = MULTI_RESULTS / args.run
    if not run_dir.is_dir():
        raise SystemExit(f"no such run: {run_dir}")
    print(reporting.render(reporting.build(run_dir)))
    return 0


# --- shared --------------------------------------------------------------------------

# --- episode -------------------------------------------------------------------------

def _budget_line(config: Config) -> str:
    """The one-line policy echo for the run banner."""
    if not config.budget:
        return "off"
    if config.budget_limit is not None:
        line = f"on: B = {config.budget_limit:g} (pinned)"
    else:
        line = (f"on: B = {config.budget_base:g} + "
                f"{config.budget_per_entry:g}*|oracle| + {config.budget_patience:g}")
    if config.budget_rounding:
        line += f", rounded up to {config.budget_rounding}s"
    if config.tool_costs:
        line += f", costs {config.tool_costs}"
    return line


def command_episode_run(args) -> int:
    from .episode import pipeline, task as task_module

    config = _config(args, EPISODE_RESULTS)
    if not config.multi_run:
        raise SystemExit("--multi-run is required: which results/multiturn/<run> to run")

    task_ids = task_module.ids(config.multi_run)
    if args.task:
        wanted = set(args.task)
        task_ids = [item for item in task_ids if item in wanted]
    if args.scenario:
        scenarios = tuple(args.scenario)
        task_ids = [item for item in task_ids
                    if any(f"_{name}_" in item for name in scenarios)]
    if args.limit:
        task_ids = task_ids[:args.limit]
    if not task_ids:
        raise SystemExit("selection matched no multi-turn tasks")

    print(f"run       {config.run_dir}")
    print(f"tasks     {len(task_ids)} from {MULTI_RESULTS / config.multi_run}")
    print(f"solver    {config.solver_model}/{config.solver_effort}, "
          f"max {config.max_steps} steps")
    print(f"simulator gate={'on' if config.gate else 'off'} "
          f"fallback={config.fallback}"
          f"{f'/{config.loc_mode}' if config.fallback == 'loc' else ''} "
          f"selector={'on' if config.selector else 'off'} "
          f"({config.simulator_model} / {config.selector_model})")
    print(f"budget    {_budget_line(config)}")
    print(f"workers   {args.workers}\n", flush=True)

    manifest = pipeline.run(config, config.run_dir, config.multi_run, task_ids,
                            resume=args.resume, workers=args.workers)
    print("\n" + (config.run_dir / "report.md").read_text(encoding="utf-8"))
    print(f"cost      ${manifest['cost']['cost_usd']}")
    return 0


def command_episode_single(args) -> int:
    """The same harness over a single-turn run, so the pair is comparable.

    Two conditions, and the choice matters more than it looks.  `--tools off` is the
    designed single-turn setting -- a complete specification and nowhere to go but the
    prompt.  `--tools on` keeps the whole environment and removes only `ask_user`, which
    is the condition a multi-turn run should actually be compared against: subtracting a
    multi-turn score from a no-tools single-turn score measures the tools as well as the
    missing information, and reports the sum as if it were one thing.
    """
    from .episode import pipeline, task as task_module

    args.multi_run = ""
    config = _config(args, EPISODE_RESULTS)
    config.ask_user = False          # there is no oracle to ask; the spec is complete
    config.selector = False
    if not args.single_run:
        raise SystemExit("--single-run is required: which results/singleturn/<run> to run")
    if config.budget and not config.environment:
        raise SystemExit("--budget on with --tools off is inert: a budget prices "
                         "actions, and submit-only has none (submit costs nothing)")

    task_ids = task_module.ids(args.single_run, stage="single")
    if args.task:
        wanted = set(args.task)
        task_ids = [item for item in task_ids if item in wanted]
    if args.scenario:
        scenarios = tuple(args.scenario)
        task_ids = [item for item in task_ids
                    if any(f"_{name}_" in item for name in scenarios)]
    if args.limit:
        task_ids = task_ids[:args.limit]
    if not task_ids:
        raise SystemExit("selection matched no single-turn tasks")

    condition = "tools, no ask_user" if config.environment else "submit only"
    print(f"run       {config.run_dir}")
    print(f"tasks     {len(task_ids)} from {SINGLE_RESULTS / args.single_run}")
    print(f"solver    {config.solver_model}/{config.solver_effort}, "
          f"max {config.max_steps} steps")
    print(f"condition {condition}")
    print(f"budget    {_budget_line(config)}")
    print(f"workers   {args.workers}\n", flush=True)

    manifest = pipeline.run(config, config.run_dir, args.single_run, task_ids,
                            resume=args.resume, workers=args.workers, stage="single")
    print("\n" + (config.run_dir / "report.md").read_text(encoding="utf-8"))
    print(f"cost      ${manifest['cost']['cost_usd']}")
    return 0


def command_episode_probe(args) -> int:
    """Ask the simulator questions whose correct handling is known in advance.

    No solver and no database: this measures the simulator itself, which is the thing the
    fallback conditions differ in.  Run it once per condition over the same corpus and the
    two `guard.csv` files are the comparison.
    """
    from .episode import probe as probe_module
    from .episode import task as task_module

    config = _config(args, PROBE_RESULTS)
    if not config.multi_run:
        raise SystemExit("--multi-run is required: which results/multiturn/<run> to probe")
    if config.fallback == "loc":
        from .episode.pipeline import check_inventories
        check_inventories(config.multi_run, task_module.ids(config.multi_run))

    task_ids = task_module.ids(config.multi_run)
    if args.task:
        wanted = set(args.task)
        task_ids = [item for item in task_ids if item in wanted]
    if args.limit:
        task_ids = task_ids[:args.limit]
    if not task_ids:
        raise SystemExit("selection matched no multi-turn tasks")

    print(f"run       {config.run_dir}")
    print(f"tasks     {len(task_ids)} from {MULTI_RESULTS / config.multi_run}")
    print(f"method    {probe_module.METHOD.get(config.fallback, config.fallback)} "
          f"(--fallback {config.fallback}"
          f"{f' --loc-mode {config.loc_mode}' if config.fallback == 'loc' else ''})")
    print(f"models    {config.simulator_model} / judge {config.selector_model}\n",
          flush=True)

    summary = probe_module.run(config, config.run_dir, config.multi_run, task_ids,
                               paraphrases=not args.no_paraphrase,
                               judged=not args.no_judge)
    print("\n" + probe_module.render(summary))
    print(f"\nwritten   {config.run_dir / 'guard.csv'}")
    print(f"cost      ${summary['cost']['cost_usd']}")
    return 0


def command_episode_guard(args) -> int:
    """Merge finished probe runs into the one CSV the figure reads."""
    import json as _json

    from .episode import probe as probe_module

    summaries = []
    for name in args.run:
        path = PROBE_RESULTS / name / "summary.json"
        if not path.is_file():
            raise SystemExit(f"no finished probe run at {path}")
        summaries.append(_json.loads(path.read_text(encoding="utf-8")))

    sources = {item["source_run"] for item in summaries}
    if len(sources) > 1:
        raise SystemExit(f"these runs probed different corpora ({', '.join(sorted(sources))}) "
                         f"-- a figure that put them side by side would be comparing two "
                         f"task sets as well as two methods")
    out = Path(args.out) if args.out else PROBE_RESULTS / "guard.csv"
    out.write_text(probe_module.guard_csv(*summaries), encoding="utf-8")
    for summary in summaries:
        print(probe_module.render(summary))
        print()
    print(f"written   {out}")
    return 0


def command_episode_grade(args) -> int:
    """EX per episode. Not a score -- benchmark-design 7 still owns that."""
    from .episode.grade import grade_run

    run_dir = _episode_dir(args)
    stage, source = _source_of(run_dir)
    config = Config.from_env()
    summary = grade_run(run_dir, args.multi_run or source,
                        statement_timeout_ms=config.statement_timeout_ms, stage=stage,
                        workers=args.workers)
    _cleanup()
    for item in summary["results"]:
        mark = "pass" if item["correct"] else "FAIL"
        print(f"  {item['task_id']:<20} {mark:<5} {_metrics_line(item.get('metrics') or {})}"
              f"{item['reason'][:70]}")
    print(f"\n{summary['passed']}/{summary['episodes']} passed")
    perf = summary.get("performance") or {}
    if perf:
        print(f"B2: {perf['ex_passed']}/{perf['episodes']} pass EX, "
              f"{perf['performance_passed']}/{perf['episodes']} pass performance, "
              f"{perf['both_passed']}/{perf['episodes']} pass both; "
              f"mean speedup vs baseline {perf['mean_speedup_vs_baseline']}x, "
              f"work {perf['mean_work_ratio_vs_baseline']}x, "
              f"ratio vs gold {perf['mean_ratio_vs_gold']}, "
              f"score_v1 {perf['mean_score_v1']}")
    return 0


def command_episode_verify(args) -> int:
    from .episode.verify import verify

    run_dir = _episode_dir(args)
    stage, source = _source_of(run_dir)
    verdicts = verify(run_dir, args.multi_run or source, stage=stage)
    bad = [item for item in verdicts if not item["ok"]]
    for item in verdicts:
        mark = "ok" if item["ok"] else "BAD"
        detail = "; ".join(item["problems"]) if item["problems"] else (
            f"{item['termination']}, recovered "
            f"{item['recovered']}/{item['oracle_size']}")
        print(f"  {item['task_id']:<20} {mark:<4} {detail}")
    print(f"\n{len(verdicts) - len(bad)}/{len(verdicts)} well-formed")
    return 1 if bad else 0


def command_episode_report(args) -> int:
    from .episode import report as reporting

    run_dir = _episode_dir(args)
    reporting.write(run_dir)
    print((run_dir / "report.md").read_text(encoding="utf-8"))
    return 0


def command_episode_summary(args) -> int:
    """The cross-run table: injections, steps, questions, recovery and EX per cell."""
    from .episode import report as reporting

    run_dirs = []
    for name in args.runs:
        run_dir = _episode_dir(args, name)
        if not (run_dir / "tasks").is_dir():
            raise SystemExit(f"{run_dir} has no tasks/ directory")
        run_dirs.append(run_dir)
    table = reporting.summary_table(run_dirs)
    body = (f"# Episode summary\n\nRuns: {', '.join(args.runs)}\n\n{table}")
    print(body)
    if args.out:
        Path(args.out).write_text(body, encoding="utf-8")
        print(f"written to {args.out}")
    return 0


def _source_of(run_dir) -> tuple:
    """Which stage's run this episode run played, from its own manifest."""
    path = run_dir / "manifest.json"
    if not path.is_file():
        raise SystemExit(f"{path} is missing; pass --multi-run")
    manifest = json.loads(path.read_text(encoding="utf-8"))
    stage = manifest.get("stage", "multi")
    return stage, manifest.get("source_run") or manifest.get("multi_run", "")


def _verify_endpoint(context: dict) -> tuple:
    """What two verifiers must not share: one database on one instance.

    Resolved inside the worker thread, because that is also what pins the thread to its
    instance (common/db/endpoints).
    """
    from .common.db import backend

    dialect = context.get("dialect", "")
    settings = getattr(backend(dialect), "config", dict)() or {}
    return (dialect, settings.get("port", 0), context.get("database", ""))


def _cleanup() -> None:
    """Drop the worker schemas of every backend this process actually touched."""
    from .common.db import loaded

    for driver in loaded().values():
        if hasattr(driver, "drop_worker_schemas"):
            driver.drop_worker_schemas()


def command_check_db(args) -> int:
    """Run each selected record's ORIGINAL gold and calls. No model calls, no cost."""
    config = Config.from_env()
    tasks = _tasks(args)
    bad = 0
    for task in tasks:
        driver = backend(task.dialect)
        started = time.time()
        trace = driver.trace(task.database, task.preamble, task.plsql,
                             list(task.record.get("call") or []),
                             statement_timeout_ms=config.statement_timeout_ms)
        failed = [o for o in trace.outcomes if not o.ok]
        distinct = len({o.state for o in trace.outcomes if o.ok})
        ok = trace.ok and not failed
        bad += 0 if ok else 1
        print(f"{'ok ' if ok else 'BAD'} {task.task_id:22s} db={task.database:28s} "
              f"{time.time() - started:5.1f}s calls={len(trace.outcomes)} "
              f"failed={len(failed)} distinct={distinct} "
              f"{(trace.create_error or (failed[0].error if failed else ''))[:100]}")
    for dialect in sorted({task.dialect for task in tasks}):
        driver = backend(dialect)
        if hasattr(driver, "drop_worker_schemas"):
            driver.drop_worker_schemas()
        driver.close()
    print(f"\n{len(tasks) - bad}/{len(tasks)} records execute cleanly as shipped")
    return 1 if bad else 0


def command_models(args) -> int:
    """What `--model` and friends will accept, and optionally whether each one answers."""
    from dataclasses import replace as _replace

    from .common import models as registry_module
    from .common.llm import Client, ProviderError

    config = Config.from_env()
    rows = registry_module.describe()
    if args.model:
        wanted = {registry_module.normalize(name) for name in args.model}
        rows = [row for row in rows if row["alias"] in wanted]
        # A name the registry does not know is not an error: the Client reaches it as a
        # raw vendor id against the run's own provider, and `--check` must be able to
        # exercise that path too -- it is the one a DeepSeek-direct .env uses for
        # everything.
        for name in sorted(wanted - {row["alias"] for row in rows}):
            rows.append({
                "alias": name, "route": "direct", "protocol": "openai",
                "model_id": name, "key_env": "DEEPSEEK_API_KEY",
                "key": "set" if config.api_key and not config.api_key.startswith("<")
                       else "MISSING",
                "max_tokens": "", "priced": "yes" if name in PRICES else "no",
                "notes": f"not registered; addressed against {config.base_url}",
            })
    if not rows:
        print("The registry is empty. Declare models in .env as\n"
              '  PROCARENA_MODEL_<ALIAS>="route | model_id | key_env"')
        return 1

    defaults = {
        "build": config.model, "screen": config.screen_model,
        "solver": config.solver_model, "simulator": config.simulator_model,
        "selector": config.selector_model, "fallback": config.fallback_model,
    }
    used = {registry_module.normalize(name) for name in defaults.values()}

    header = f"{'':2}{'alias':<22}{'route':<10}{'model id':<28}{'key':<9}{'priced':<8}"
    if args.check:
        header += f"{'probe':<10}{'seconds':>8}"
    print(header)
    print("-" * len(header))

    failures = 0
    for row in rows:
        mark = "*" if row["alias"] in used else " "
        line = (f"{mark} {row['alias']:<22}{row['route']:<10}{row['model_id']:<28}"
                f"{row['key']:<9}{row['priced']:<8}")
        if args.check:
            # A health check, not a benchmark call: one short prompt, no retries, and a
            # budget big enough that a reasoning model does not truncate mid-thought.
            probe = Client(_replace(config, max_tokens=2048, max_retries=1,
                                    timeout=min(config.timeout, 120.0), cache=False))
            started = time.time()
            try:
                reply = probe.complete("Reply with the single word: ok",
                                       model=row["alias"], effort="low",
                                       label="models --check")
                verdict = "ok" if reply.text.strip() else "empty"
            except (ProviderError, SystemExit) as error:
                verdict = "FAIL"
                failures += 1
                row["error"] = str(error)
            line += f"{verdict:<10}{time.time() - started:>8.1f}"
        print(line)

    print(f"\n* = selected by the current .env "
          f"({', '.join(f'{role}={name}' for role, name in defaults.items())})")
    if args.check:
        for row in rows:
            if row.get("error"):
                print(f"\n{row['alias']}: {row['error']}")
        print(f"\n{len(rows) - failures}/{len(rows)} answered")
    unpriced = [row["alias"] for row in rows if row["priced"] == "no"]
    if unpriced:
        print(f"unpriced (run reports show $0 for these): {', '.join(unpriced)}")
    return 1 if failures else 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="procarena", description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    groups = parser.add_subparsers(dest="stage", required=True)

    # --- base ------------------------------------------------------------------
    base = groups.add_parser("base", help="base-task construction").add_subparsers(
        dest="command", required=True)

    build = base.add_parser("build", help="run S1-S4")
    _add_selection(build)
    build.add_argument("--run", default=time.strftime("run-%Y%m%d-%H%M%S"),
                       help="run name; artefacts land in results/base/<run>/")
    build.add_argument("--model", default=None,
                       help=f"model for S1/S2/S3-adjudicate/S4 (default {PRO})")
    build.add_argument("--screen-model", default=None,
                       help=f"S3 screening model (default {FLASH})")
    build.add_argument("--rounds", type=int, default=None)
    build.add_argument("--max-round-attempts", type=int, default=None)
    build.add_argument("--max-calls", type=int, default=None)
    build.add_argument("--min-calls", type=int, default=None)
    build.add_argument("--min-distinct-states", type=int, default=None)
    build.add_argument("--max-call-attempts", type=int, default=None)
    build.add_argument("--workers", type=int, default=None)
    build.add_argument("--verify-gold", action="store_true",
                       help="after each S1 round, check the procedure actually runs")
    build.add_argument("--cache", action="store_true",
                       help="reuse identical prompts across runs; off for production")
    build.add_argument("--resume", action="store_true")
    build.set_defaults(func=command_base_build)

    verify = base.add_parser("verify", help="replay every gold against itself")
    verify.add_argument("--run", required=True)
    verify.set_defaults(func=command_base_verify)

    report = base.add_parser("report", help="rebuild report.json / report.md")
    report.add_argument("--run", required=True)
    report.set_defaults(func=command_base_report)

    # --- single ----------------------------------------------------------------
    single = groups.add_parser("single",
                               help="single-turn construction").add_subparsers(
        dest="command", required=True)

    sbuild = single.add_parser("build", help="run T0-T3 over a finished base run")
    _add_selection(sbuild)
    sbuild.add_argument("--base-run", required=True,
                        help="which results/base/<run> the base tasks come from")
    sbuild.add_argument("--run", default=time.strftime("run-%Y%m%d-%H%M%S"),
                        help="run name; artefacts land in results/singleturn/<run>/")
    sbuild.add_argument("--model", default=None, help=f"model for T1/T3 (default {PRO})")
    sbuild.add_argument("--workers", type=int, default=None)
    sbuild.add_argument("--a3-demo-calls", type=int, default=None)
    sbuild.add_argument("--a4-max-slot-share", type=float, default=None)
    sbuild.add_argument("--a4-target-slots", action="store_true", default=None,
                        help="also blank the column each assignment writes to "
                             "(the fourth slot kind in single design 4, A4)")
    sbuild.add_argument("--b1-anchor", choices=("input", "original", "round1"),
                        default=None)
    sbuild.add_argument("--b3-mutations", default=None,
                        help="syntax:semantic, corpus parity is 4:3")
    sbuild.add_argument("--b4-hole-modes", default=None, help="e.g. tail:45,hole:55")
    sbuild.add_argument("--b4-min-hole-share", type=float, default=None,
                        help="floor on the hole's share of the body; the cap alone let "
                             "holes down to 0.036 through")
    sbuild.add_argument("--b4-min-statements", type=int, default=None,
                        help="statements the hole must contain (never below 2)")
    sbuild.add_argument("--b4-max-hole-share", type=float, default=None,
                        help="admission ceiling on how much of the body the hole may be")
    sbuild.add_argument("--material-retries", type=int, default=None)
    sbuild.add_argument("--prompt-variant", default=None,
                        help="which wording T3 writes in; default 'full' is the current "
                             "behaviour. See single/prompts.VARIANTS")
    sbuild.add_argument("--prompt-budget-chars", type=int, default=None,
                        help="length target handed to the writer; never a gate")
    sbuild.add_argument("--b2-degradations", type=int, default=None,
                        help="patterns the slow version must apply (default 2)")
    sbuild.add_argument("--b2-min-slowdown", type=float, default=None,
                        help="build gate: slow / gold by the clock (default 1.5)")
    sbuild.add_argument("--b2-min-speedup", type=float, default=None,
                        help="grading: baseline / candidate (default 1.1)")
    sbuild.add_argument("--b2-criterion", choices=("time", "work", "both"), default=None,
                        help="what grading compares: the clock, the work counter, or both")
    sbuild.add_argument("--b2-scale-rows", type=int, default=None,
                        help="top of the scale ladder, rows per table (default 10000)")
    sbuild.add_argument("--b2-scale-budget", type=float, default=None,
                        help="seconds the gold may take on a rung (default 5)")
    sbuild.add_argument("--b2-no-separation", dest="b2_require_separation",
                        action="store_false", default=None,
                        help="accept a slow version on the bare ratio, without also "
                             "requiring that its runs never overlap the gold's")
    sbuild.add_argument("--b2-repeats", type=int, default=None,
                        help="timed repeats per role, median taken (default 5)")
    sbuild.add_argument("--no-c2-roundtrip", action="store_true",
                        help="skip C2's executable round trip; weakens its identity check")
    sbuild.add_argument("--c2-compile-source", action="store_true",
                        help="also compile the source-dialect procedure; needs the "
                             "counterpart server with the same databases loaded")
    sbuild.add_argument("--cache", action="store_true")
    sbuild.add_argument("--resume", action="store_true")
    sbuild.set_defaults(func=command_single_build)

    sverify = single.add_parser(
        "verify", help="submit each task's reference answer and check its criterion")
    sverify.add_argument("--run", required=True)
    sverify.add_argument("--workers", type=int, default=10,
                         help="verifiers in parallel; two never share one database on "
                              "one instance")
    sverify.set_defaults(func=command_single_verify)

    scheck = single.add_parser(
        "check-b1", help="do the B1 change requests cover every anchor->gold difference?")
    scheck.add_argument("--run", required=True)
    scheck.set_defaults(func=command_single_check_b1)

    scheck2 = single.add_parser(
        "check-b2", help="does each B2 task reject its own slow version and accept its gold?")
    scheck2.add_argument("--run", required=True)
    scheck2.set_defaults(func=command_single_check_b2)

    sreport = single.add_parser("report", help="rebuild report.json / report.md")
    sreport.add_argument("--run", required=True)
    sreport.set_defaults(func=command_single_report)

    # --- multi -----------------------------------------------------------------
    multi = groups.add_parser("multi",
                              help="multi-turn construction").add_subparsers(
        dest="command", required=True)

    mbuild = multi.add_parser("build", help="run P0-P4 over a finished single-turn run")
    _add_selection(mbuild)
    mbuild.add_argument("--single-run", required=True,
                        help="which results/singleturn/<run> the tasks come from")
    mbuild.add_argument("--run", default=time.strftime("run-%Y%m%d-%H%M%S"),
                        help="run name; artefacts land in results/multiturn/<run>/")
    mbuild.add_argument("--model", default=None,
                        help=f"model for P1/P2/P3 (default {PRO})")
    mbuild.add_argument("--workers", type=int, default=None)
    mbuild.add_argument("--jargon", type=int, default=None,
                        help="x; default is the profile's rule (design 10.1)")
    mbuild.add_argument("--mask", type=int, default=None, help="y; default per profile")
    mbuild.add_argument("--contradict", type=int, default=None,
                        help="z; 0 or 1, default 1 wherever it applies")
    mbuild.add_argument("--max-perturbation-share", type=float, default=None,
                        help="upper bound on overridden counts, as a share of the "
                             "surface's units (default 0.35)")
    mbuild.add_argument("--mask-marking", choices=("silent", "marked"), default=None)
    mbuild.add_argument("--announce", choices=("none", "generic", "counts"), default=None,
                        help="what the framing tells the solver about the perturbations")
    mbuild.add_argument("--jargon-guess-gate", action="store_true",
                        help="redraw a coined term a cheap model can decode from the "
                             "perturbed document alone (design 4.1)")
    mbuild.add_argument("--knowledge-kinds", default=None,
                        help="knowledge kinds the jargon budget may be split across "
                             "(default jargon,commonsense,reasoning)")
    mbuild.add_argument("--knowledge-additive", action="store_true",
                        help="give commonsense and reasoning slots of their own instead "
                             "of carving them out of the jargon budget; raises the "
                             "perturbation total")
    mbuild.add_argument("--knowledge-mix", default=None,
                        help="draw weights jargon:commonsense:reasoning (default 2:1:1)")
    mbuild.add_argument("--no-commonsense-probe", action="store_true",
                        help="skip the Flash probe that checks a commonsense "
                             "compression is decodable")
    mbuild.add_argument("--no-reasoning-probe", action="store_true",
                        help="skip the derivation probe on reasoning compressions")
    mbuild.add_argument("--contradiction-mix", default=None,
                        help="draw weights requirement:env-schema (default 2:1)")
    mbuild.add_argument("--contradiction-kind", default=None,
                        choices=("requirement", "env_schema"),
                        help="force every contradiction to one kind instead of sampling")
    mbuild.add_argument("--no-env-schema", action="store_true",
                        help="never draw the environment-schema contradiction kind")
    mbuild.add_argument("--material-retries", type=int, default=None)
    mbuild.add_argument("--no-requirements", action="store_true",
                        help="skip P5, so the tasks carry no requirement inventory and "
                             "cannot be played with `episode run --fallback loc`")
    mbuild.add_argument("--cache", action="store_true")
    mbuild.add_argument("--resume", action="store_true")
    mbuild.set_defaults(func=command_multi_build)

    mreq = multi.add_parser(
        "requirements",
        help="write the requirement inventory into a run built before P5 existed")
    mreq.add_argument("--run", required=True)
    mreq.add_argument("--task", action="append", default=[])
    mreq.add_argument("--model", default=None, help=f"P5 (default {FLASH})")
    mreq.add_argument("--workers", type=int, default=None)
    mreq.add_argument("--material-retries", type=int, default=None)
    mreq.add_argument("--resume", action="store_true",
                      help="leave tasks that already have an inventory alone")
    mreq.set_defaults(func=command_multi_requirements)

    mverify = multi.add_parser(
        "verify", help="revert every perturbation and re-grade the reference answer")
    mverify.add_argument("--run", required=True)
    mverify.set_defaults(func=command_multi_verify)

    mtier = multi.add_parser(
        "tier", help="derive a weaker tier by reverting one operator (no model calls)")
    mtier.add_argument("--run", required=True)
    mtier.add_argument("--drop", required=True,
                       choices=("jargon", "commonsense", "reasoning", "mask",
                                "contradiction", "env_contradiction"))
    mtier.add_argument("--into", default=None, help="run name for the derived tier")
    mtier.set_defaults(func=command_multi_tier)

    mreport = multi.add_parser("report", help="rebuild report.json / report.md")
    mreport.add_argument("--run", required=True)
    mreport.set_defaults(func=command_multi_report)

    # --- shared ----------------------------------------------------------------
    check = groups.add_parser("check-db",
                              help="execute the shipped golds and calls; no model calls")
    _add_selection(check)
    check.set_defaults(func=command_check_db)

    # --- episode ----------------------------------------------------------------
    episode = groups.add_parser(
        "episode", help="run built multi-turn tasks against a solver").add_subparsers(
        dest="command", required=True)

    def _add_run_root(parser: argparse.ArgumentParser) -> None:
        parser.add_argument("--run-root", default="",
                            help="write the run under results/<this>/ instead of the "
                                 "stage default, e.g. `experiments` (see "
                                 "results/experiments/README.md)")

    def _add_budget_args(parser: argparse.ArgumentParser) -> None:
        parser.add_argument("--budget", choices=("on", "off"), default=None,
                            help="action-cost budget: B = base + per-entry*|oracle| + "
                                 "patience, tools priced per call (default off)")
        parser.add_argument("--budget-base", type=float, default=None,
                            help="base term (default 14)")
        parser.add_argument("--budget-per-entry", type=float, default=None,
                            help="per-oracle-entry term (default 2)")
        parser.add_argument("--budget-patience", type=float, default=None,
                            help="patience term (default 6)")
        parser.add_argument("--budget-limit", type=float, default=None,
                            help="absolute limit override, for pinned comparisons")
        parser.add_argument("--budget-rounding", type=int, default=None,
                            help="round the formula limit up to a multiple of this")
        parser.add_argument("--tool-costs", default=None,
                            help="price overrides, e.g. 'ask_user=3,sample_rows=1'")

    erun = episode.add_parser("run", help="play every task in a multi-turn run")
    erun.add_argument("--multi-run", required=True,
                      help="which results/multiturn/<run> to play")
    erun.add_argument("--run", default=time.strftime("ep-%Y%m%d-%H%M%S"))
    erun.add_argument("--solver-model", default=None,
                      help=f"the system under test (default {PRO})")
    erun.add_argument("--solver-effort", default=None)
    erun.add_argument("--max-steps", type=int, default=None)
    erun.add_argument("--episode-timeout", type=float, default=None)
    erun.add_argument("--gate", choices=("on", "off"), default=None, help="F1")
    erun.add_argument("--fallback", choices=("off", "loc", "gold", "snippet", "on"),
                      default=None,
                      help="what answers a question F2 could not place: loc (the "
                           "requirement inventory, no gold), gold (F3, the complete task, "
                           "told not to quote it), snippet (the BIRD-INTERACT baseline: "
                           "told to quote it). Anything but off is a separately reported "
                           "condition; `on` is the old name for gold")
    erun.add_argument("--loc-mode", choices=("generative", "extract"), default=None,
                      help="generative (default) writes an answer from the items it "
                           "selected; extract returns their text verbatim")
    erun.add_argument("--selector", choices=("on", "off"), default=None)
    erun.add_argument("--selector-options", type=int, default=None)
    erun.add_argument("--simulator-model", default=None, help=f"F1/F2 (default {FLASH})")
    erun.add_argument("--selector-model", default=None)
    erun.add_argument("--fallback-model", default=None)
    erun.add_argument("--loc-model", default=None, help="the loc answer stage")
    erun.add_argument("--sample-rows-max", type=int, default=None)
    erun.add_argument("--episodes-per-database", type=int, default=None)
    erun.add_argument("--workers", type=int, default=4)
    erun.add_argument("--scenario", action="append", choices=SCENARIOS)
    erun.add_argument("--task", action="append")
    erun.add_argument("--limit", type=int)
    erun.add_argument("--resume", action="store_true")
    _add_run_root(erun)
    _add_budget_args(erun)
    erun.set_defaults(func=command_episode_run)

    esingle = episode.add_parser(
        "single", help="play a single-turn run with the same harness, for comparison")
    esingle.add_argument("--single-run", required=True,
                         help="which results/singleturn/<run> to play")
    esingle.add_argument("--run", default=time.strftime("sp-%Y%m%d-%H%M%S"))
    esingle.add_argument("--tools", choices=("on", "off"), default="off",
                         help="off (default) is the designed single-turn setting; on "
                              "keeps the environment and drops only ask_user, which is "
                              "the condition comparable to a multi-turn run")
    esingle.add_argument("--solver-model", default=None)
    esingle.add_argument("--solver-effort", default=None)
    esingle.add_argument("--max-steps", type=int, default=None)
    esingle.add_argument("--episode-timeout", type=float, default=None)
    esingle.add_argument("--sample-rows-max", type=int, default=None)
    esingle.add_argument("--episodes-per-database", type=int, default=None)
    esingle.add_argument("--workers", type=int, default=4)
    esingle.add_argument("--scenario", action="append", choices=SCENARIOS)
    esingle.add_argument("--task", action="append")
    esingle.add_argument("--limit", type=int)
    esingle.add_argument("--resume", action="store_true")
    _add_budget_args(esingle)
    _add_run_root(esingle)
    esingle.set_defaults(func=command_episode_single)

    eprobe = episode.add_parser(
        "probe", help="score the simulator itself on questions with known handling")
    eprobe.add_argument("--multi-run", required=True,
                        help="which results/multiturn/<run> to probe")
    eprobe.add_argument("--run", default=time.strftime("pr-%Y%m%d-%H%M%S"))
    eprobe.add_argument("--fallback", choices=("off", "loc", "gold", "snippet", "on"),
                        default=None, help="the condition being measured")
    eprobe.add_argument("--loc-mode", choices=("generative", "extract"), default=None)
    eprobe.add_argument("--gate", choices=("on", "off"), default=None)
    eprobe.add_argument("--simulator-model", default=None)
    eprobe.add_argument("--fallback-model", default=None)
    eprobe.add_argument("--loc-model", default=None)
    eprobe.add_argument("--selector-model", default=None, help="the judge")
    eprobe.add_argument("--solver-effort", default=None, help="effort for every call")
    eprobe.add_argument("--no-paraphrase", action="store_true",
                        help="skip the reworded adversarial probes, keeping the set "
                             "fully deterministic")
    eprobe.add_argument("--no-judge", action="store_true",
                        help="routing, lint and bypass only -- no model judgement")
    eprobe.add_argument("--task", action="append")
    eprobe.add_argument("--limit", type=int)
    eprobe.set_defaults(func=command_episode_probe)

    eguard = episode.add_parser(
        "guard", help="merge finished probe runs into one guard.csv")
    eguard.add_argument("--run", action="append", required=True,
                        help="a finished probe run; pass once per condition")
    eguard.add_argument("--out", default=None)
    eguard.set_defaults(func=command_episode_guard)

    egrade = episode.add_parser("grade", help="EX per episode (not a score)")
    egrade.add_argument("--run", required=True)
    egrade.add_argument("--multi-run", default="")
    egrade.add_argument("--workers", type=int, default=10,
                        help="graders in parallel; two never share one database on one "
                             "instance, so PROCARENA_PG_PORTS widens this")
    _add_run_root(egrade)
    egrade.set_defaults(func=command_episode_grade)

    everify = episode.add_parser("verify", help="every episode has a well-formed record")
    everify.add_argument("--run", required=True)
    everify.add_argument("--multi-run", default="")
    _add_run_root(everify)
    everify.set_defaults(func=command_episode_verify)

    ereport = episode.add_parser("report", help="rebuild report.json / report.md")
    ereport.add_argument("--run", required=True)
    _add_run_root(ereport)
    ereport.set_defaults(func=command_episode_report)

    esummary = episode.add_parser(
        "summary", help="one table over several episode runs: per scenario x dialect, "
                        "the injected counts, steps, questions, recovery and EX")
    esummary.add_argument("--runs", required=True, nargs="+",
                          help="episode run names under results/episodes/")
    esummary.add_argument("--out", default=None, help="also write the table here")
    esummary.set_defaults(func=command_episode_summary)

    mlist = groups.add_parser(
        "models", help="what --model / --solver-model accept, and whether they answer")
    mlist.add_argument("--check", action="store_true",
                       help="send one short prompt to each and report what came back")
    mlist.add_argument("--model", action="append",
                       help="repeatable; check only these aliases")
    mlist.set_defaults(func=command_models)

    args = parser.parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
