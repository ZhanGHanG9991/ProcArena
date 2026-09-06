"""Running a whole multi-turn run's worth of episodes.

Parallelism is bounded twice.  `--workers` is the usual pool, and on top of it there is a
**per-database** semaphore, because an episode holds one write transaction open for its
whole life (design 5.2): two episodes on the same corpus database would block each other
on the same rows for minutes, and the failure would look like a hung solver rather than
like a lock.

`--resume` skips a task that already has an `episode.json`, exactly as the other stages
resume, so a run interrupted at task 40 costs 40 episodes and not 65.
"""

from __future__ import annotations

import json
import os
import threading
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

from ..common.config import Config
from ..common.db import backend
from ..common.journal import Journal
from ..common.llm import Client, Ledger
from . import budget as budget_module
from . import report as report_module
from . import task as task_module
from . import tokens as tokens_module
from .runner import Episode, Settings
from .transcript import Transcript


def settings_from(config: Config) -> Settings:
    return Settings(
        max_steps=config.max_steps, episode_timeout=config.episode_timeout,
        gate=config.gate, fallback=config.fallback, loc_mode=config.loc_mode,
        selector=config.selector,
        selector_options=config.selector_options,
        sample_rows_max=config.sample_rows_max,
        environment=config.environment, ask_user=config.ask_user,
        budget=config.budget, budget_base=config.budget_base,
        budget_per_entry=config.budget_per_entry,
        budget_patience=config.budget_patience, budget_limit=config.budget_limit,
        budget_rounding=config.budget_rounding,
        tool_costs=(budget_module.parse_costs(config.tool_costs)
                    if config.tool_costs else None),
        solver_model=config.solver_model, solver_effort=config.solver_effort,
        simulator_model=config.simulator_model, selector_model=config.selector_model,
        fallback_model=config.fallback_model, loc_model=config.loc_model)


class RunInProgress(SystemExit):
    """Two processes writing one run directory. It corrupts silently, so it is refused."""


class NoInventory(SystemExit):
    """`--fallback loc` over a corpus built before P5. Refused for the whole run."""


def check_inventories(source_run: str, task_ids: list, *, stage: str = "multi") -> None:
    """Every task can answer, or none of them runs.

    Not a per-task skip.  A run where half the tasks had a loc channel and half silently
    fell back to the non-answer would produce one number over two conditions, and nothing
    in the record would say which task was in which -- the same shape of quiet
    incomparability the `.running` lock exists to prevent.
    """
    missing = [task_id for task_id in task_ids
               if not task_module.load(source_run, task_id, with_parent=False,
                                       stage=stage).requirements]
    if missing:
        shown = ", ".join(missing[:5]) + (f" (+{len(missing) - 5} more)"
                                          if len(missing) > 5 else "")
        raise NoInventory(
            f"--fallback loc needs a requirement inventory, and {len(missing)} of "
            f"{len(task_ids)} task(s) in {source_run} have none: {shown}\n"
            f"Write them first:  procarena multi requirements --run {source_run} --resume")


def _claim(run_dir: Path, resume: bool) -> Path:
    """Take the run directory, or refuse it.

    Found the hard way: two `episode single` processes were started against the same
    `--run` by accident, and nothing stopped them.  Each episode's files were written by
    whichever process finished it last and `run.jsonl` by whichever exited last, so the
    run looked complete, verified 25/25, and disagreed with its own per-task records in 16
    of 25 places.  A run that is wrong in a way its own verify cannot see is the worst
    shape a result can have, and one lock file is the whole fix.
    """
    lock = run_dir / ".running"
    if lock.is_file():
        raise RunInProgress(
            f"{lock} exists: another process is running this run, or one died holding it. "
            f"Use a different --run, or delete the lock if you are sure nothing is running.")
    if (run_dir / "run.jsonl").is_file() and not resume:
        raise RunInProgress(
            f"{run_dir} already holds a finished run. Pass --resume to continue it, or "
            f"choose a different --run -- writing a second run into it would mix them.")
    lock.write_text(f"{os.getpid()}\n", encoding="utf-8")
    return lock


def run(config: Config, run_dir: Path, source_run: str, task_ids: list, *,
        resume: bool = False, workers: int = 4, stage: str = "multi") -> dict:
    # Multi-turn only: a single-turn task has no oracle to fall back *from*, so it has no
    # inventory either, and pointing `multi requirements` at a single-turn run would be
    # advice that cannot be followed.
    if config.fallback == "loc" and stage == "multi":
        check_inventories(source_run, task_ids, stage=stage)
    run_dir.mkdir(parents=True, exist_ok=True)
    lock = _claim(run_dir, resume)
    try:
        return _run(config, run_dir, source_run, task_ids,
                    resume=resume, workers=workers, stage=stage)
    finally:
        lock.unlink(missing_ok=True)


def _run(config: Config, run_dir: Path, source_run: str, task_ids: list, *,
         resume: bool = False, workers: int = 4, stage: str = "multi") -> dict:
    (run_dir / "tasks").mkdir(exist_ok=True)
    (run_dir / "trace").mkdir(exist_ok=True)
    ledger = Ledger()
    solver = Client(config, ledger, role="solver")
    harness = Client(_harness_config(config), ledger, role="simulator")
    settings = settings_from(config)

    locks: dict = {}
    guard = threading.Lock()

    def database_lock(dialect: str, name: str) -> threading.Semaphore:
        """One lock per *physical* database, i.e. per (instance, name).

        Two episodes on one database interlock because each holds a write transaction for
        its whole life.  Two episodes on the same database *name* at two different
        endpoints do not: the instances are replicas, so those are two separate servers
        holding two separate copies.  Keying this on the bare name serialised the second
        case as well, which cost 17.5% of worker capacity on the ds-flash run
        (`ev-mtf-loc63-*`: 24.1 worker-hours, 36.6% of it in a1 alone) and could not be
        relieved by adding instances, because the extra instances never entered the key.

        The endpoint is the calling thread's, and `endpoints.slot` binds a thread to one
        instance for life, so the port read here is the port `session()` will connect to
        below.  A dialect with a single endpoint (oracle) returns one constant and this is
        byte-for-byte the previous behaviour.
        """
        settings = getattr(backend(dialect), "config", None)
        endpoint = settings().get("port") if settings else None
        key = (dialect, endpoint, name)
        with guard:
            if key not in locks:
                locks[key] = threading.Semaphore(max(1, config.episodes_per_database))
            return locks[key]

    started = time.time()
    records, done = [], 0
    with ThreadPoolExecutor(max_workers=max(1, workers)) as pool:
        futures = {
            pool.submit(_one, config, run_dir, source_run, task_id, solver, harness,
                        settings, resume, database_lock, stage): task_id
            for task_id in task_ids
        }
        for future in as_completed(futures):
            record = future.result()
            records.append(record)
            done += 1
            print(f"  [{done}/{len(task_ids)}] {record['task_id']:<20} "
                  f"{record.get('termination', '?'):<14} "
                  f"steps={record.get('steps', 0):<3} "
                  f"recovered={record.get('recovered', 0)}/{record.get('oracle_size', 0)}",
                  flush=True)

    records.sort(key=lambda item: item["task_id"])
    with (run_dir / "run.jsonl").open("w", encoding="utf-8") as handle:
        for record in records:
            handle.write(json.dumps(record, ensure_ascii=False) + "\n")

    manifest = {
        "run": run_dir.name,
        "stage": stage,
        "source_run": source_run,
        # Kept under its old name too: `episode grade` and `episode verify` read it, and a
        # multi-turn run written before this field existed still has to load.
        "multi_run": source_run if stage == "multi" else "",
        "condition": records[0].get("condition", "") if records else "",
        "episodes": len(records),
        "seconds": round(time.time() - started, 1),
        "settings": {
            "solver_model": config.solver_model, "solver_effort": config.solver_effort,
            "simulator_model": config.simulator_model,
            "selector_model": config.selector_model,
            "fallback_model": config.fallback_model,
            "loc_model": config.loc_model,
            "max_steps": config.max_steps, "gate": config.gate,
            "fallback": config.fallback, "loc_mode": config.loc_mode,
            "selector": config.selector,
            "selector_options": config.selector_options,
            # The budget policy lives here once; per-record blocks carry the resolved
            # per-task numbers.
            "budget": ({"on": True, "base": config.budget_base,
                        "per_entry": config.budget_per_entry,
                        "patience": config.budget_patience,
                        "limit": config.budget_limit,
                        "rounding": config.budget_rounding,
                        "costs": settings.tool_costs
                                 or dict(budget_module.DEFAULT_COSTS)}
                       if config.budget else {"on": False}),
        },
        # This *process's* spend, which is not the run's whenever `--resume` was used:
        # a resumed episode is read off disk and never touches this ledger.  The run's
        # own total is `report.json`'s `tokens`, summed from the per-task records, and
        # the two are allowed to differ only in that direction.
        "cost": ledger.snapshot(),
        "cost_covers": "this process only; resumed episodes are not in it",
    }
    (run_dir / "manifest.json").write_text(json.dumps(manifest, indent=1),
                                           encoding="utf-8")
    report_module.write(run_dir)
    return manifest


def _harness_config(config: Config) -> Config:
    """The simulator runs on the benchmark's own credentials, never the solver's."""
    from dataclasses import replace
    return replace(config, model=config.simulator_model)


def _one(config: Config, run_dir: Path, source_run: str, task_id: str,
         solver: Client, harness: Client, settings: Settings,
         resume: bool, database_lock, stage: str = "multi") -> dict:
    directory = run_dir / "tasks" / task_id
    if resume and (directory / "episode.json").is_file():
        return json.loads((directory / "episode.json").read_text(encoding="utf-8"))

    task = task_module.load(source_run, task_id, stage=stage)
    journal = Journal(run_dir / "trace" / f"{task_id}.jsonl")
    transcript = Transcript(directory)
    database = task.db_context.get("database", "")

    with database_lock(task.dialect, database):
        session = backend(task.dialect).session(
            database, task.db_context.get("preamble") or [],
            statement_timeout_ms=config.statement_timeout_ms)
        try:
            episode = Episode(task, session, solver=solver, harness=harness,
                              journal=journal, transcript=transcript, settings=settings)
            record = episode.run()
        except Exception as error:  # noqa: BLE001 - one bad episode must not stop a run
            # The journal is this task's ledger and outlives the episode object, so an
            # episode that died still reports what it spent getting there.
            record = {"task_id": task_id, "scenario": task.scenario,
                      "stage": stage, "tier": task.tier,
                      "termination": "harness_error",
                      "error": f"{type(error).__name__}: {error}",
                      "steps": 0, "recovered": 0, "oracle_size": len(task.oracle),
                      "tokens": tokens_module.block(
                          journal.tokens, cached_calls=journal.cached_calls),
                      "submitted": False}
        finally:
            session.close()

    record["source_run"] = source_run
    record["multi_run"] = source_run if stage == "multi" else ""
    transcript.episode(record)
    return record
