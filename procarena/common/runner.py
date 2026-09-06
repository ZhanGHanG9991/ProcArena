"""Running many items through a build function, and the on-disk layout of what comes out.

    results/
      .llm_cache/                     shared across every run, only written when --cache
      base/<run>/                     base-task construction   (docs/base-task-build-design.md)
        manifest.json                 what was run, with which knobs, on which models
        run.jsonl                     one line per finished item -- the resume source
        tasks/<task_id>.json          the emitted base task, survivors only
        drops/<task_id>.json          status, stage, and everything the item got to build
        trace/<task_id>.jsonl         every model call and gate decision, as it happened
        report.json / report.md       written at the end of the run
      singleturn/<run>/               single-turn construction (docs/single-turn-task-build-design.md)
        tasks/<task_id>/task.json     plus that task's material files, side by side
        ... otherwise the same

One artefact per task, rather than one big file per run, for two reasons: a killed run
leaves every finished task intact, and `--resume` is then a directory listing rather than
a parse of a partially-written array.  The stage a run belongs to is the *first* path
component, so `results/base` and `results/singleturn` never have to be told apart by
reading a file.

Workers are sized for *latency*.  The provider-wide in-flight cap lives in the client and
is a different number for a different reason: the model chain per record is a real
dependency chain, so worker count shortens the run only by overlapping records.
"""

from __future__ import annotations

import json
import threading
import time
from collections.abc import Callable, Sequence
from dataclasses import asdict, dataclass, field
from pathlib import Path

from .config import Config
from .db import loaded
from .journal import Journal
from .llm import Client, Ledger


@dataclass
class Outcome:
    """What one item's build produced, whichever stage built it."""

    task_id: str
    dialect: str
    scenario: str
    status: str                       # "ok", or the failure status of the stage's taxonomy
    stage: str = ""                   # where it stopped
    detail: str = ""
    seconds: float = 0.0
    cost_usd: float = 0.0
    record: dict | None = None        # the emitted task, when status == "ok"
    debris: dict = field(default_factory=dict)  # partial artefacts, when it dropped

    @property
    def ok(self) -> bool:
        return self.status == "ok"


def write_json_task(root: Path, outcome: Outcome) -> None:
    """Default success writer: one JSON file per task."""
    path = root / "tasks" / f"{outcome.task_id}.json"
    path.write_text(json.dumps(outcome.record, ensure_ascii=False, indent=2),
                    encoding="utf-8")


class Run:
    """A thread pool over `build_fn`, plus the artefact layout above.

    `build_fn` and `write_fn` are what separate one construction stage from another; the
    resume logic, the manifest, the ledger and the console line are identical for both and
    live here once.
    """

    def __init__(self, config: Config, items: Sequence, *,
                 build_fn: Callable[..., Outcome],
                 write_fn: Callable[[Path, Outcome], None] = write_json_task,
                 stage: str = "base") -> None:
        self.config = config
        self.items = list(items)
        self.stage = stage
        self.root = config.run_dir
        self.ledger = Ledger()
        self.client = Client(config, self.ledger)
        self._build_fn = build_fn
        self._write_fn = write_fn
        self._print_lock = threading.Lock()
        for name in ("tasks", "drops", "trace"):
            (self.root / name).mkdir(parents=True, exist_ok=True)

    # --- resume ---------------------------------------------------------------
    def done_ids(self) -> set[str]:
        done = {path.stem for path in (self.root / "drops").glob("*.json")}
        for path in (self.root / "tasks").iterdir():
            if path.is_dir():
                if (path / "task.json").is_file():
                    done.add(path.name)
            elif path.suffix == ".json":
                done.add(path.stem)
        return done

    # --- artefacts ------------------------------------------------------------
    def _write(self, outcome: Outcome) -> None:
        if outcome.ok:
            self._write_fn(self.root, outcome)
        else:
            path = self.root / "drops" / f"{outcome.task_id}.json"
            path.write_text(json.dumps({
                "task_id": outcome.task_id, "dialect": outcome.dialect,
                "scenario": outcome.scenario, "status": outcome.status,
                "stage": outcome.stage, "detail": outcome.detail,
                "seconds": outcome.seconds, "cost_usd": outcome.cost_usd,
                **outcome.debris,
            }, ensure_ascii=False, indent=2, default=str), encoding="utf-8")

        summary = {key: value for key, value in asdict(outcome).items()
                   if key not in ("record", "debris")}
        with self._print_lock:
            with (self.root / "run.jsonl").open("a", encoding="utf-8") as handle:
                handle.write(json.dumps(summary, ensure_ascii=False) + "\n")

    def manifest(self, extra: dict | None = None) -> None:
        settings = {key: (str(value) if isinstance(value, Path) else value)
                    for key, value in vars(self.config).items() if key != "api_key"}
        payload = {
            "stage": self.stage,
            "run": self.root.name,
            "tasks": [item.task_id for item in self.items],
            "task_count": len(self.items),
            "config": settings,
            **(extra or {}),
        }
        (self.root / "manifest.json").write_text(
            json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")

    # --- execution ------------------------------------------------------------
    def _one(self, item) -> Outcome:
        # Database connections are not closed per task: they are cached per thread behind
        # a small LRU, a pool thread handles many tasks, and reconnecting per task would
        # be the dominant cost of a stage that otherwise runs in well under a second.
        # `execute` closes them once, when the pool is done.
        journal = Journal(self.root / "trace" / f"{item.task_id}.jsonl")
        return self._build_fn(item, self.client, self.config, journal)

    def execute(self, resume: bool = False) -> list[Outcome]:
        from concurrent.futures import ThreadPoolExecutor, as_completed

        pending = self.items
        if resume:
            done = self.done_ids()
            pending = [item for item in self.items if item.task_id not in done]
            if done:
                print(f"[resume] {len(done)} task(s) already finished, "
                      f"{len(pending)} to go")

        outcomes: list[Outcome] = []
        started = time.time()
        total = len(pending)
        if not total:
            return outcomes

        with ThreadPoolExecutor(max_workers=self.config.workers) as pool:
            futures = {pool.submit(self._one, item): item for item in pending}
            for finished, future in enumerate(as_completed(futures), 1):
                outcome = future.result()
                self._write(outcome)
                outcomes.append(outcome)
                with self._print_lock:
                    mark = "ok " if outcome.ok else "DROP"
                    print(f"[{finished:3d}/{total}] {mark} {outcome.task_id:22s} "
                          f"{outcome.status:26s} {outcome.seconds:6.0f}s "
                          f"${outcome.cost_usd:.3f}"
                          + (f"  {outcome.detail[:90]}" if not outcome.ok else ""),
                          flush=True)

        print(f"\nwall clock {(time.time() - started) / 60:.1f} min, "
              f"spend ${self.ledger.cost:.2f}")
        for driver in loaded().values():
            if hasattr(driver, "drop_worker_schemas"):
                driver.drop_worker_schemas()
            driver.close()
        return outcomes
