#!/usr/bin/env python3
"""Build reproducible, EX-filtered single-turn challenge runs.

The source tasks and their episode grades stay untouched.  This script joins graded
source runs by task id, selects a fixed-size challenge set, copies the complete
single-turn task directories outside ``results/``, and leaves a compatibility symlink
under ``results/singleturn`` for the existing multi-turn CLI.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import math
import os
import shutil
import subprocess
import time
from collections import Counter
from dataclasses import dataclass
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "results"
DEFAULT_OUTPUT = ROOT / "datasets" / "direct"
SCENARIOS = ("a1", "a2", "a3", "a4", "a5", "b1", "b3", "b4")
SEED = "plbench-filtered-v1"
DEFAULT_STRATEGY = "all-fail-longest-gold"

OLD_SOURCES = {
    "a1": ("fin-a1", "ev-fin-a1"),
    "a2": ("fin-a2", "ev-fin-a2"),
    "a3": ("fin-a3", "ev-fin-a3"),
    "a4": ("f2-a4", "ev-f2-a4"),
    "a5": ("fin-a5", "ev-fin-a5"),
    "b1": ("fin-b1", "ev-fin-b1"),
    "b3": ("fin-b3", "ev-fin-b3"),
    "b4": ("f2-b4", "ev-f2-b4"),
}


@dataclass(frozen=True)
class Candidate:
    task_id: str
    scenario: str
    correct: bool
    reason: str
    grade: dict
    base_run: str
    single_run: str
    episode_run: str
    task_dir: Path
    episode_task_dir: Path
    gold_plsql_length: int = 0

    @property
    def dataset_index(self) -> int | None:
        try:
            return int(self.task_id.rsplit("_", 1)[1])
        except (IndexError, ValueError):
            return None


def _hash(seed: str, scenario: str, bucket: str, task_id: str) -> str:
    value = f"{seed}:{scenario}:{bucket}:{task_id}".encode()
    return hashlib.sha256(value).hexdigest()


def choose(candidates: list[Candidate], *, size: int = 120,
           min_ex: float = 0.30, seed: str = SEED) -> list[Candidate]:
    """Minimise observed EX without selecting below ``min_ex`` when feasible."""
    if size <= 0:
        raise ValueError("size must be positive")
    if not 0 <= min_ex <= 1:
        raise ValueError("min_ex must be between zero and one")
    if not candidates:
        return []

    scenario = candidates[0].scenario
    if any(item.scenario != scenario for item in candidates):
        raise ValueError("one selection may contain only one scenario")
    if len({item.task_id for item in candidates}) != len(candidates):
        raise ValueError("candidate task ids must be unique")

    target = min(size, len(candidates))
    failures = sorted((item for item in candidates if not item.correct),
                      key=lambda item: _hash(seed, scenario, "fail", item.task_id))
    passes = sorted((item for item in candidates if item.correct),
                    key=lambda item: _hash(seed, scenario, "pass", item.task_id))

    # If there are too few passing tasks to keep a full-sized selection at the EX
    # floor, prefer the largest target that still honours the floor.  This is only a
    # last-resort path after the available PostgreSQL pool has been exhausted.
    if min_ex and len(passes) < math.ceil(min_ex * target - 1e-9):
        target = min(target, math.floor(len(passes) / min_ex + 1e-9))
    max_failures = math.floor((1.0 - min_ex) * target + 1e-9)
    failure_count = min(len(failures), max_failures, target)
    pass_count = target - failure_count
    if len(passes) < pass_count:
        pass_count = len(passes)
        failure_count = min(len(failures), max_failures, target - pass_count)

    selected = failures[:failure_count] + passes[:pass_count]
    return sorted(selected, key=lambda item: item.task_id)


def choose_all_fail_longest(candidates: list[Candidate], *, size: int = 120
                            ) -> list[Candidate]:
    """Keep every EX failure and fill with the longest correct gold procedures.

    The current policy requires exactly ``size`` tasks whenever the pool is large
    enough.  It is impossible to satisfy both that requirement and "keep every failure"
    when failures alone exceed ``size``, so that case is rejected rather than silently
    discarding failures.
    """
    if size <= 0:
        raise ValueError("size must be positive")
    if not candidates:
        return []
    scenario = candidates[0].scenario
    if any(item.scenario != scenario for item in candidates):
        raise ValueError("one selection may contain only one scenario")
    if len({item.task_id for item in candidates}) != len(candidates):
        raise ValueError("candidate task ids must be unique")

    target = min(size, len(candidates))
    failures = sorted((item for item in candidates if not item.correct),
                      key=lambda item: item.task_id)
    if len(failures) > target:
        raise ValueError(
            f"{scenario} has {len(failures)} failures, more than target size {target}; "
            "cannot keep every failure in a fixed-size selection")
    passes = sorted((item for item in candidates if item.correct),
                    key=lambda item: (-item.gold_plsql_length, item.task_id))
    selected = failures + passes[:target - len(failures)]
    return sorted(selected, key=lambda item: item.task_id)


def choose_b3_protocol_clean_fill(candidates: list[Candidate], *, size: int = 120
                                  ) -> list[Candidate]:
    """Prefer executable outcomes, using rejected submissions only to reach ``size``.

    All passes and genuine EX failures are usable.  Among rejected submissions, a valid
    JSON patch that failed to apply is preferred over malformed JSON; within either
    fallback bucket, longer gold procedures rank first and task ID breaks ties.
    """
    if not candidates:
        return []
    if any(item.scenario != "b3" for item in candidates):
        raise ValueError("b3-protocol-clean-fill is only valid for scenario b3")
    if len({item.task_id for item in candidates}) != len(candidates):
        raise ValueError("candidate task ids must be unique")
    if size <= 0:
        raise ValueError("size must be positive")

    target = min(size, len(candidates))
    clean = [item for item in candidates
             if item.correct or not item.reason.startswith("submission rejected:")]
    if len(clean) >= target:
        return choose_all_fail_longest(clean, size=target)
    patch_rejected = [item for item in candidates
                      if item.reason.startswith("submission rejected:")
                      and "not valid JSON" not in item.reason]
    invalid_json = [item for item in candidates
                    if item.reason.startswith("submission rejected:")
                    and "not valid JSON" in item.reason]
    rank = lambda item: (-item.gold_plsql_length, item.task_id)
    supplement = sorted(patch_rejected, key=rank) + sorted(invalid_json, key=rank)
    selected = clean + supplement[:target - len(clean)]
    return sorted(selected, key=lambda item: item.task_id)


def wilson(passed: int, total: int) -> tuple[float, float]:
    if total <= 0:
        return (0.0, 0.0)
    z = 1.959963984540054
    p = passed / total
    denominator = 1 + z * z / total
    centre = (p + z * z / (2 * total)) / denominator
    margin = z * math.sqrt(p * (1 - p) / total + z * z / (4 * total * total))
    margin /= denominator
    return (max(0.0, centre - margin), min(1.0, centre + margin))


def source_pairs(scenario: str) -> list[tuple[str, str]]:
    return [OLD_SOURCES[scenario],
            (f"x1-{scenario}", f"ev-x1-{scenario}"),
            (f"x2-{scenario}", f"ev-x2-{scenario}")]


def load_candidates(scenario: str, *, exclude_submission_rejected: bool = False
                    ) -> tuple[list[Candidate], list[dict]]:
    found: dict[str, Candidate] = {}
    sources = []
    for single_run, episode_run in source_pairs(scenario):
        single_dir = RESULTS / "singleturn" / single_run
        grades_path = RESULTS / "episodes" / episode_run / "grades.json"
        if not single_dir.is_dir() and not grades_path.is_file():
            continue
        if not single_dir.is_dir() or not grades_path.is_file():
            raise SystemExit(f"incomplete source pair: {single_run} / {episode_run}")
        single_manifest = json.loads(
            (single_dir / "manifest.json").read_text(encoding="utf-8"))
        base_run = str(single_manifest.get("base_run")
                       or (single_manifest.get("config") or {}).get("base_run") or "")
        base_dir = RESULTS / "base" / base_run
        base_manifest_path = base_dir / "manifest.json"
        if not base_run or not base_manifest_path.is_file():
            raise SystemExit(f"base manifest is missing for {single_run}: {base_run}")
        base_manifest = json.loads(base_manifest_path.read_text(encoding="utf-8"))
        episode_manifest_path = RESULTS / "episodes" / episode_run / "manifest.json"
        if not episode_manifest_path.is_file():
            raise SystemExit(f"episode manifest is missing: {episode_manifest_path}")
        episode_manifest = json.loads(
            episode_manifest_path.read_text(encoding="utf-8"))
        grades = json.loads(grades_path.read_text(encoding="utf-8"))
        rows = grades.get("results") or []
        source_count = 0
        excluded_rejected = 0
        for row in rows:
            if str(row.get("scenario") or scenario) != scenario:
                continue
            if (exclude_submission_rejected and not bool(row.get("correct"))
                    and str(row.get("reason") or "").startswith("submission rejected:")):
                excluded_rejected += 1
                continue
            task_id = str(row["task_id"])
            task_dir = single_dir / "tasks" / task_id
            episode_task_dir = RESULTS / "episodes" / episode_run / "tasks" / task_id
            if not (task_dir / "task.json").is_file():
                raise SystemExit(f"graded task is missing: {task_dir}")
            if not (episode_task_dir / "episode.json").is_file():
                raise SystemExit(f"episode task is missing: {episode_task_dir}")
            task_record = json.loads(
                (task_dir / "task.json").read_text(encoding="utf-8"))
            gold_plsql = task_record.get("gold_plsql") or ""
            if not isinstance(gold_plsql, str):
                raise SystemExit(
                    f"graded task has non-string gold_plsql: {task_dir / 'task.json'}")
            item = Candidate(
                task_id=task_id,
                scenario=scenario,
                correct=bool(row.get("correct")),
                reason=str(row.get("reason") or ""),
                grade=row,
                base_run=base_run,
                single_run=single_run,
                episode_run=episode_run,
                task_dir=task_dir,
                episode_task_dir=episode_task_dir,
                gold_plsql_length=len(gold_plsql),
            )
            previous = found.get(task_id)
            if previous is not None and previous != item:
                raise SystemExit(f"conflicting duplicate task id: {task_id}")
            found[task_id] = item
            source_count += 1
        sources.append({
            "base_run": base_run,
            "single_run": single_run,
            "episode_run": episode_run,
            "base_input": int(base_manifest.get("task_count") or 0),
            "base_built": len(list((base_dir / "tasks").glob("*.json"))),
            "single_input": int(single_manifest.get("task_count") or 0),
            "single_built": len(list((single_dir / "tasks").glob("*/task.json"))),
            "graded": source_count,
            "raw_graded": int(grades.get("episodes") or 0),
            "excluded_submission_rejected": excluded_rejected,
            "passed": int(grades.get("passed") or 0),
            "episodes": int(grades.get("episodes") or 0),
            "generation_config": {
                "base": base_manifest.get("config") or {},
                "single": single_manifest.get("config") or {},
            },
            "solver_config": episode_manifest.get("settings") or {},
        })
    return sorted(found.values(), key=lambda item: item.task_id), sources


def _task_record(item: Candidate, selected: bool, *, seed: str,
                 strategy: str) -> dict:
    bucket = "pass" if item.correct else "fail"
    if strategy == "all-fail-longest-gold":
        if not item.correct:
            reason = "selected because every EX failure is retained"
        elif selected:
            reason = "selected among correct tasks by descending gold PL/SQL length"
        else:
            reason = "not selected after the longest correct tasks filled the target"
    else:
        if strategy == "b3-protocol-clean-fill":
            rejected = item.reason.startswith("submission rejected:")
            invalid_json = rejected and "not valid JSON" in item.reason
            if not rejected:
                reason = "selected because the submission formed a gradable candidate"
            elif selected and not invalid_json:
                reason = "selected as a valid-JSON patch fallback needed to reach 120"
            elif selected:
                reason = "selected by descending gold length as a last-resort JSON fallback"
            elif invalid_json:
                reason = "excluded malformed JSON after the 120-task target was filled"
            else:
                reason = "excluded rejected patch after the 120-task target was filled"
        else:
            reason = (f"selected by deterministic {bucket} bucket rank" if selected
                      else f"not reached by deterministic {bucket} bucket rank")
    return {
        "task_id": item.task_id,
        "dataset_index": item.dataset_index,
        "base_run": item.base_run,
        "single_run": item.single_run,
        "episode_run": item.episode_run,
        "original_grade": item.grade,
        "gold_plsql_length_chars": item.gold_plsql_length,
        "selected": selected,
        "selection_reason": reason,
        "selection_bucket": bucket,
        "selection_hash": (_hash(seed, item.scenario, bucket, item.task_id)
                           if strategy == "floor-hash" else None),
    }


def _stats(items: list[Candidate]) -> dict:
    total = len(items)
    passed = sum(item.correct for item in items)
    low, high = wilson(passed, total)
    return {"tasks": total, "passed": passed, "failed": total - passed,
            "ex": round(passed / total, 6) if total else None,
            "wilson_95": [round(low, 6), round(high, 6)]}


def _format_ci(stats: dict) -> str:
    low, high = stats["wilson_95"]
    return f"{100 * low:.1f}–{100 * high:.1f}%"


def _report(scenario: str, pool: list[Candidate], selected: list[Candidate],
            sources: list[dict], requested: int, strategy: str,
            exclude_submission_rejected: bool) -> str:
    pool_stats, selected_stats = _stats(pool), _stats(selected)
    reasons = Counter(item.reason or "passed" for item in pool if not item.correct)
    target_met = (selected_stats["ex"] is not None
                  and 0.30 <= selected_stats["ex"] <= 0.70)
    lines = [f"# Filtered single-turn: {scenario}", "",
             f"- Candidate pool: {pool_stats['passed']}/{pool_stats['tasks']} = "
             f"{100 * (pool_stats['ex'] or 0):.1f}% EX",
             f"- Selected: {selected_stats['passed']}/{selected_stats['tasks']} = "
             f"{100 * (selected_stats['ex'] or 0):.1f}% EX",
             f"- Requested size: {requested}",
             f"- Selection strategy: `{strategy}`",
             f"- Submission-rejected failures excluded: "
             f"{sum(row['excluded_submission_rejected'] for row in sources)}",
             f"- 30–70% target: {'met' if target_met else 'not met'}", "",
             "## Sources", "",
             "| base | base yield | single | single yield | episode | kept/raw graded | passed |",
             "| --- | ---: | --- | ---: | --- | ---: | ---: |"]
    lines += [f"| {row['base_run']} | {row['base_built']}/{row['base_input']} | "
              f"{row['single_run']} | {row['single_built']}/{row['single_input']} | "
              f"{row['episode_run']} | {row['graded']}/{row['raw_graded']} | "
              f"{row['passed']} |"
              for row in sources]
    lines += ["", "## Pool failure reasons", ""]
    lines += ([f"- {count} × `{reason}`" for reason, count in reasons.most_common()]
              or ["- None"])
    if strategy == "all-fail-longest-gold":
        lines += ["", "## Selection rule", "",
                  "Every EX failure is retained. Correct tasks fill the remaining "
                  "slots in descending `gold_plsql` character length, with task ID "
                  "as the deterministic tie-breaker."]
    elif strategy == "b3-protocol-clean-fill":
        selected_rejected = sum(
            item.reason.startswith("submission rejected:") for item in selected)
        selected_invalid = sum(
            item.reason.startswith("submission rejected:")
            and "not valid JSON" in item.reason for item in selected)
        lines += ["", "## Selection rule", "",
                  "All submissions that formed executable candidates are retained. "
                  "To reach 120, valid-JSON patches that did not apply rank before "
                  "malformed JSON, then longer `gold_plsql` ranks first.", "",
                  f"- Rejected submissions retained as fillers: {selected_rejected}",
                  f"- Of those, malformed JSON: {selected_invalid}"]
    if exclude_submission_rejected:
        lines += ["", "Failures whose grade reason starts with `submission rejected:` "
                  "are protocol/application failures: no executable candidate procedure "
                  "was formed. They are excluded from this pool."]
    lines += ["", "The complete selected and unselected task lists are in "
              "`selection.json`.", ""]
    return "\n".join(lines)


def build_scenario(scenario: str, *, output: Path, size: int, min_ex: float,
                   seed: str, commit: str, strategy: str,
                   exclude_submission_rejected: bool, create_link: bool) -> dict:
    pool, sources = load_candidates(
        scenario, exclude_submission_rejected=exclude_submission_rejected)
    if not pool:
        raise SystemExit(f"no graded candidates for {scenario}")
    if strategy == "all-fail-longest-gold":
        selected = choose_all_fail_longest(pool, size=size)
    elif strategy == "b3-protocol-clean-fill":
        selected = choose_b3_protocol_clean_fill(pool, size=size)
    else:
        selected = choose(pool, size=size, min_ex=min_ex, seed=seed)
    selected_ids = {item.task_id for item in selected}

    destination = output / scenario
    if destination.exists() or destination.is_symlink():
        raise SystemExit(f"refusing to overwrite existing output: {destination}")
    temporary = output / f".{scenario}.tmp-{os.getpid()}"
    if temporary.exists():
        shutil.rmtree(temporary)
    (temporary / "tasks").mkdir(parents=True)
    try:
        for item in selected:
            shutil.copytree(item.task_dir, temporary / "tasks" / item.task_id)
            evaluation = temporary / "tasks" / item.task_id / "evaluation"
            shutil.copytree(item.episode_task_dir, evaluation)
            (evaluation / "grade.json").write_text(
                json.dumps(item.grade, indent=2, ensure_ascii=False) + "\n",
                encoding="utf-8")

        pool_stats, selected_stats = _stats(pool), _stats(selected)
        minimum_failures = math.ceil((1.0 - 0.70) * len(selected) - 1e-9)
        manifest = {
            "stage": "singleturn",
            "run": f"filtered-{scenario}",
            "scenario": scenario,
            "dialect": "postgres",
            "tasks": [item.task_id for item in selected],
            "task_count": len(selected),
            "git_commit": commit,
            "filtering": {"strategy": strategy, "seed": seed,
                          "requested_size": size, "min_ex": min_ex,
                          "exclude_submission_rejected":
                              exclude_submission_rejected,
                          "excluded_submission_rejected":
                              sum(row["excluded_submission_rejected"]
                                  for row in sources),
                          "max_ex": 0.70, "pool": pool_stats,
                          "selected": selected_stats,
                          "target_reachable": (
                              len(selected) == size
                              and pool_stats["failed"] >= minimum_failures
                              and selected_stats["ex"] is not None
                              and min_ex <= selected_stats["ex"] <= 0.70),
                          "sources": sources},
            "selected_tasks": [
                _task_record(item, True, seed=seed, strategy=strategy)
                for item in selected
            ],
            "created": time.strftime("%Y-%m-%d %H:%M:%S %z"),
        }
        selection = {
            "scenario": scenario,
            "strategy": strategy,
            "seed": seed,
            "pool": [_task_record(item, item.task_id in selected_ids, seed=seed,
                                  strategy=strategy)
                     for item in pool],
            "selected_task_ids": [item.task_id for item in selected],
            "unselected_task_ids": [item.task_id for item in pool
                                    if item.task_id not in selected_ids],
        }
        (temporary / "manifest.json").write_text(
            json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        (temporary / "selection.json").write_text(
            json.dumps(selection, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        (temporary / "report.md").write_text(
            _report(scenario, pool, selected, sources, size, strategy,
                    exclude_submission_rejected),
            encoding="utf-8")
        temporary.rename(destination)
    except Exception:
        shutil.rmtree(temporary, ignore_errors=True)
        raise

    if create_link:
        link = RESULTS / "singleturn" / f"filtered-{scenario}"
        if link.exists() or link.is_symlink():
            raise SystemExit(f"refusing to replace compatibility path: {link}")
        link.symlink_to(destination.relative_to(link.parent, walk_up=True),
                        target_is_directory=True)
    return manifest


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--scenario", action="append", choices=SCENARIOS)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT)
    parser.add_argument("--size", type=int, default=120)
    parser.add_argument("--min-ex", type=float, default=0.30)
    parser.add_argument("--seed", default=SEED)
    parser.add_argument("--strategy", choices=("all-fail-longest-gold", "floor-hash",
                                                "b3-protocol-clean-fill"),
                        default=DEFAULT_STRATEGY)
    parser.add_argument("--exclude-submission-rejected", action="store_true",
                        help="drop failures for which no executable candidate was formed")
    parser.add_argument("--no-links", action="store_true",
                        help="do not create results/singleturn/filtered-* symlinks")
    parser.add_argument("--refresh-summary-only", action="store_true",
                        help="rebuild root manifest/summary from existing scenarios")
    args = parser.parse_args()

    scenarios = tuple(args.scenario or SCENARIOS)
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    commit = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT,
                            check=True, capture_output=True, text=True).stdout.strip()
    if not args.refresh_summary_only:
        [build_scenario(scenario, output=output, size=args.size,
                        min_ex=args.min_ex, seed=args.seed, commit=commit,
                        strategy=args.strategy,
                        exclude_submission_rejected=
                            args.exclude_submission_rejected,
                        create_link=not args.no_links)
         for scenario in scenarios]

    all_manifests = []
    for scenario in SCENARIOS:
        path = output / scenario / "manifest.json"
        if path.is_file():
            all_manifests.append(json.loads(path.read_text(encoding="utf-8")))
    strategies = {item["filtering"].get("strategy") for item in all_manifests}
    aggregate_strategy = next(iter(strategies)) if len(strategies) == 1 else "per-scenario"
    summary = {"git_commit": commit, "strategy": aggregate_strategy, "seed": args.seed,
               "requested_size": args.size, "min_ex": args.min_ex, "scenarios": {
                   item["scenario"]: item["filtering"] for item in all_manifests}}
    (output / "manifest.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    lines = ["# Filtered single-turn summary", "",
             "| scenario | pool EX | pool 95% CI | selected | challenge EX | challenge 95% CI | target |",
             "| --- | ---: | ---: | ---: | ---: | ---: | --- |"]
    for item in all_manifests:
        block = item["filtering"]
        pool, selected = block["pool"], block["selected"]
        ex = selected["ex"]
        met = ex is not None and 0.30 <= ex <= 0.70
        lines.append(f"| {item['scenario']} | {pool['passed']}/{pool['tasks']} "
                     f"({100 * (pool['ex'] or 0):.1f}%) | {_format_ci(pool)} | "
                     f"{selected['tasks']} | "
                     f"{selected['passed']}/{selected['tasks']} "
                     f"({100 * (selected['ex'] or 0):.1f}%) | "
                     f"{_format_ci(selected)} | "
                     f"{'met' if met else 'not met'} |")
    (output / "summary.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
