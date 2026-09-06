"""B2 -- Performance Optimization.

The gold is the *fast* reference.  The material is a **slow version** of it -- the same
behaviour written the way slow production code gets written: one DML per row instead of a
set-based statement, a lookup per row instead of a join, an aggregate recomputed inside a
loop -- and the task is to get back to the gold's efficiency without changing what the
procedure does.  The old B2 pipeline made its slow versions by adding busy loops of
`COUNT(*)`, which a solver could delete without understanding anything; here the prompt
names the real patterns and the gates below decide whether they were really applied.

Two things the database decides, and both are the identity check of design 2:

* **Equivalence.** `ex.evaluate(gold, slow, calls)` must pass -- the slow version *is* the
  gold, behaviourally, on the grading suite -- and on the scaled data it is timed on, it
  must end in the same state as the gold.
* **Measurably slower.** On tables scaled to `b2_scale_rows` (`perf.compare`, repeated,
  rotating order, medians), the slow version must take at least `b2_min_slowdown` times
  the gold's time -- **and its measured runs must not overlap the gold's**.  The ratio
  alone cannot carry this gate: it compares two medians of a handful of noisy samples,
  and one procedure's own repeats spread by 1.15x on PostgreSQL and up to 7.5x on Oracle
  XE, so at any threshold near 1.1 the gate is inside the noise of its own measurement.
  Non-overlap is the same question asked without a threshold -- was every run of the slow
  version slower than every run of the gold -- and on the built tasks it separates the
  two real degradations from the one that was only ever slower on paper.  The
  deterministic work counters are recorded alongside but decide nothing by default:
  PostgreSQL's are blind to this scenario's degradations (gold and slow version measured
  identical scans, tuples and writes), so the clock is the only measure available on both
  dialects.

The prompt is subtracted the way B1's is: it says the procedure is correct and too slow,
and nothing about where or why.  Grading adds one check to EX -- `performance` -- and the
criterion travels with the task (`grading.performance`), including the slow procedure's
own text, so that grading never depends on the material the multi-turn stage perturbs.
"""

from __future__ import annotations

import re

from ...common import ex, perf
from ...common.ask import ask
from ...common.config import Config
from ...common.dialect import DIALECT_NAMES, DIALECT_NOTES
from ...common.journal import Journal
from ...common.llm import Client
from ...common.plsql import SignatureError, complexity, signature, strip_noise
from ...common.replies import require
from .. import prompts
from ..basetasks import BaseTask
from ..materials import Built, Contract, Material

MATERIAL = "current_procedure.sql"

CONTRACT = Contract(
    register="performance ticket",
    keeps="""- The framing: the attached procedure is functionally correct and is the \
specification of the required behaviour; it is too slow; rewrite it so that it does \
exactly the same thing with less database work.
- That for every input the final database state must be identical to what the attached \
procedure produces, and that the parameter list must not change.
- The procedure's name and argument list exactly as given above. The argument
  names in it are placeholders: refer to arguments by position, and say what each is for.
- The output format.""",
    drops="""- Every behavioural detail. The attached procedure carries all of it, and \
restating what it does turns an optimisation task into a synthesis task with a decorative \
attachment.
- Any diagnosis: where the procedure is slow, which construct is inefficient, or how to \
fix it. Do not mention loops, cursors, row-by-row processing, set-based rewrites, bulk \
operations, joins, sub-queries, indexes, or any other technique. Finding the inefficiency \
is the task.""",
    notes="- Write it as a short ticket from an operations team that has seen the "
          "procedure run slowly on real data volumes but has not read the code.",
)

# `FOR i IN 1..200 LOOP` -- the busy loop the old pipeline's slow versions were made of.
_RANGE_LOOP = re.compile(r"\bFOR\s+[\w$#]+\s+IN\s+(?:REVERSE\s+)?[^\s;]+\s*\.\.", re.I)
# Physical row addresses.  A per-row UPDATE keyed on ctid is a TID scan, which neither
# pg_stat's scan counters nor any real legacy procedure ever shows; the slow version has
# to address rows the way the reference does, so the work it adds is work that counts.
_PHYSICAL_ADDRESS = re.compile(r"\b(?:ctid|rowid)\b", re.I)


def numeric_range_loops(sql: str) -> int:
    return len(_RANGE_LOOP.findall(strip_noise(sql)))


def physical_addresses(sql: str) -> int:
    return len(_PHYSICAL_ADDRESS.findall(strip_noise(sql)))


def ladder(top: int) -> tuple[int, ...]:
    return tuple(rows for rows in perf.LADDER if rows <= top) or (top,)


def applicable(base: BaseTask, config: Config) -> str | None:
    if not base.calls:
        return "no_grading_calls"
    if complexity(base.modified_plsql)["writes"] < 1:
        return "no_observable_writes"
    return None


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    gold = base.modified_plsql
    frozen = signature(gold)
    timeout = config.statement_timeout_ms

    # --- T0.5: the scale the gold can carry ------------------------------------------
    scale_rows, detail = perf.choose_scale(
        base.task, gold, base.calls, ladder=ladder(config.b2_scale_rows),
        budget_seconds=config.b2_scale_budget, statement_timeout_ms=timeout)
    journal.event("t0_scale", scale_rows=scale_rows,
                  tried=detail.get("tried"), error=detail.get("error", ""))
    if not scale_rows:
        return Built.drop("not_scalable",
                          detail.get("error") or "the gold fits no rung of the scale "
                          f"ladder within {config.b2_scale_budget}s: {detail.get('tried')}")

    status, problem = "", ""
    for attempt in range(1, config.material_retries + 2):
        parsed = ask(
            client, journal,
            prompts.T1_B2_DEGRADE.format(
                dialect=DIALECT_NAMES[base.dialect], modified_plsql=gold,
                schema=base.schema_text, count=config.b2_degradations,
                extra_patterns=(prompts.T1_B2_ORACLE_PATTERNS
                                if base.dialect == "oracle" else ""),
                dialect_notes=DIALECT_NOTES.get(base.dialect, ""),
                feedback="" if not problem else prompts.T1_B2_FEEDBACK.format(
                    problem=problem),
                JSON=prompts._JSON),
            ("degraded_plsql", "patterns"), stage="t1", label=f"t1.b2.degrade.{attempt}",
            effort=config.t1_effort, attempt=attempt)
        slow = require(parsed, "degraded_plsql")
        patterns = [item for item in (parsed.data.get("patterns") or [])
                    if isinstance(item, dict)]

        # --- T2, static: the signature is frozen; no busy loop was added --------------
        try:
            drifted = signature(slow) != frozen
        except SignatureError as error:
            return Built.drop("signature_drift", str(error))
        if drifted:
            return Built.drop("signature_drift",
                              f"{frozen.text} became {signature(slow).text}")
        if numeric_range_loops(slow) > numeric_range_loops(gold):
            status, problem = "busy_loop_added", (
                "The slow version loops over a numeric range, which is a busy loop and "
                "not a real inefficiency. Every loop must iterate over rows of a table, "
                "a query or a cursor.")
            journal.event("t2_reject", gate="busy_loop", attempt=attempt)
            continue
        if physical_addresses(slow) > physical_addresses(gold):
            status, problem = "physical_addressing", (
                "The slow version addresses rows by ctid / ROWID. Address every row by "
                "its columns -- its key, or the same predicate the reference uses -- "
                "never by a physical row address.")
            journal.event("t2_reject", gate="physical_address", attempt=attempt)
            continue

        # --- T2, execution A: the slow version is the gold, behaviourally --------------
        result = ex.evaluate(base.task, gold, slow, base.calls, statement_timeout_ms=timeout)
        journal.event("t2_identity", check="equivalent", passed=result.correct,
                      attempt=attempt, reason=result.reason)
        if not result.correct:
            status, problem = "behaviour_changed", (
                f"The slow version does not behave like the reference: {result.reason}. "
                "It must leave exactly the same database state after every call.")
            continue

        # --- T2, execution B: measurably slower on scaled data -----------------------
        # A slow version can be *very* slow at the gold's rung -- a lookup per row over
        # ten thousand rows -- and hit the statement timeout, or make four repeats take
        # a quarter of an hour.  So probe once per rung first, stepping down while the
        # slow version cannot be measured within a ceiling, and only then repeat.
        rung, comparison = _probe(base, gold, slow, scale_rows, config, journal)
        if comparison is None:
            return Built.drop("not_scalable",
                              f"the gold failed on data scaled to {rung} rows")
        scale_rows = rung
        fast, slower = comparison["gold"], comparison["slow"]
        if not fast.ok:
            return Built.drop("not_scalable",
                              f"the gold failed on data scaled to {scale_rows} rows: "
                              f"{fast.error}")
        slowdown = perf.ratio(slower.seconds, fast.seconds)
        work_ratio = comparison.work_ratio("slow", "gold")
        # The gate follows the criterion the task will be graded under, so that "the slow
        # version fails its own task and the gold passes" holds by the same measure.
        by_clock = slowdown >= config.b2_min_slowdown
        by_work = work_ratio >= config.b2_min_slowdown
        slower_enough = {"time": by_clock, "work": by_work,
                         "both": by_clock and by_work}.get(config.b2_criterion, by_clock)
        # ...and on the clock the ratio alone is not enough.  Two medians differing by
        # 1.1x says little when one procedure's own repeats spread by more than that, so
        # the samples must also not overlap: every run of the slow version slower than
        # every run of the gold.  Skipped under `work`, whose counters are exact.
        separated = comparison.separated("slow", "gold")
        if (config.b2_require_separation and config.b2_criterion != "work"
                and not separated):
            slower_enough = False
        journal.event("t2_identity", check="slower", attempt=attempt,
                      passed=slower.ok and slower.final_state == fast.final_state
                      and slower_enough, criterion=config.b2_criterion,
                      slowdown=round(slowdown, 3), work_ratio=round(work_ratio, 3),
                      separated=separated,
                      spread={"gold": round(fast.spread, 3),
                              "slow": round(slower.spread, 3)},
                      seconds={"gold": fast.seconds, "slow": slower.seconds})
        if not slower.ok:
            status, problem = "behaviour_changed", (
                f"On data scaled to about {scale_rows} rows per table the slow version "
                f"failed where the reference succeeds: {slower.error}")
            continue
        if slower.final_state != fast.final_state:
            status, problem = "behaviour_changed", (
                f"On data scaled to about {scale_rows} rows per table the slow version "
                "ends in a different database state from the reference. Check the order "
                "in which rows are processed and which rows each statement touches.")
            continue
        if not slower_enough:
            overlap = ("" if separated or config.b2_criterion == "work" else
                       " Its slowest and the reference's fastest runs also overlap, so "
                       "the difference is not distinguishable from timing noise.")
            status, problem = "not_measurably_slower", (
                f"The slow version took {slowdown:.2f}x the reference's time on data "
                f"scaled to about {scale_rows} rows per table (reference {fast.seconds:.3f}s, "
                f"yours {slower.seconds:.3f}s) and did {work_ratio:.2f}x its "
                f"{comparison.measure or 'work'}.{overlap} It must reach at least "
                f"{config.b2_min_slowdown}x by {'the clock' if config.b2_criterion == 'time' else config.b2_criterion}. "
                "Apply the patterns where the procedure touches many rows -- one DML per "
                "row over the whole matching set, a lookup per row instead of a join, an "
                "aggregate recomputed on every iteration of the longest loop -- and at "
                "several sites, not one.")
            continue

        text = slow.strip() + "\n"
        return Built(
            materials=[Material(MATERIAL, "current procedure (correct but slow)", text)],
            identity={"check": "equivalent_and_slower", "passed": True,
                      "slowdown": round(slowdown, 3), "work_ratio": round(work_ratio, 3),
                      "separated": separated,
                      "spread": {"gold": round(fast.spread, 3),
                                 "slow": round(slower.spread, 3)},
                      "measure": comparison.measure, "scale_rows": scale_rows,
                      "scaled": fast.scaled,
                      "seconds": {"gold": fast.seconds, "slow": slower.seconds},
                      "work": {"gold": fast.work, "slow": slower.work},
                      "attempts": attempt},
            hidden={"patterns": patterns, "comparison": comparison.as_record()},
            grading={"submission": "procedure", "checks": ["ex", "performance"],
                     "performance": {"criterion": config.b2_criterion,
                                     "min_speedup": config.b2_min_speedup,
                                     "repeats": config.b2_repeats,
                                     "scale_rows": scale_rows,
                                     "baseline": MATERIAL, "baseline_plsql": text}},
            facts={"patterns": [str(item.get("pattern", "")) for item in patterns]},
        )

    return Built.drop(status or "not_measurably_slower", problem)


def _probe(base: BaseTask, gold: str, slow: str, scale_rows: int, config: Config,
           journal: Journal):
    """Find the rung at which both procedures can be timed, then time them properly.

    Returns (rung, comparison); comparison is None when the gold itself failed at every
    rung tried, which `choose_scale` already ruled out once and so should not happen.
    """
    timeout = config.statement_timeout_ms
    ceiling = max(config.b2_scale_budget * 10, 30.0)
    rungs = [rows for rows in ladder(scale_rows)]
    for index, rows in enumerate(rungs):
        probe = perf.compare(base.task, {"gold": gold, "slow": slow}, base.calls,
                             scale_rows=rows, repeats=1, statement_timeout_ms=timeout)
        fast, slower = probe["gold"], probe["slow"]
        journal.event("t2_probe", scale_rows=rows, gold_ok=fast.ok, slow_ok=slower.ok,
                      gold_seconds=fast.seconds, slow_seconds=slower.seconds,
                      slow_error=slower.error[:200])
        if not fast.ok:
            continue
        too_slow = (not slower.ok and _timed_out(slower.error)) or (
            slower.ok and slower.seconds > ceiling)
        if too_slow and index + 1 < len(rungs):
            continue
        if not slower.ok:
            # A real failure, not a timeout: report it as the comparison and let the
            # caller turn it into feedback.
            return rows, probe
        return rows, perf.compare(base.task, {"gold": gold, "slow": slow}, base.calls,
                                  scale_rows=rows, repeats=config.b2_repeats,
                                  statement_timeout_ms=timeout)
    return rungs[-1], None


def _timed_out(error: str) -> bool:
    text = error.lower()
    return ("timeout" in text or "57014" in text or "ora-01013" in text
            or "dpy-4011" in text or "canceling statement" in text)
