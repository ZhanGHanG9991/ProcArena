"""The timing protocol B2 is built and graded under, in one place.

Performance is the one thing in this benchmark the database does not decide
deterministically: the clock is noisy, and the corpus databases are tiny.  So a measured
run (a) scales the tables first (`db.measure`, inside the rolled-back transaction), (b) is
repeated, with the roles taken in a rotating order so that cache warmth does not favour
whichever ran second, and (c) reports the **median** per role.  Alongside the clock it
carries the backend's deterministic work counters, read once, so a criterion that does not
want to trust the clock has something exact to use.

Everything here is serialised through one process-wide lock.  Model calls keep running in
parallel on the worker threads; only the measured runs queue, so two timings never overlap
on the same server.

Single-turn design 4 (B2) and 5 name the knobs: `scale_rows`, `repeats`, `min_slowdown`
for the build gate, `min_speedup` and `criterion` for grading.
"""

from __future__ import annotations

import statistics
import threading
from dataclasses import dataclass, field

from .corpus import Task
from .db import backend

_LOCK = threading.Lock()

# The scale ladder: the largest row count the gold can carry within the budget wins.  The
# corpus golds are often O(N x M) or worse in their table sizes -- a cursor loop nested in
# a cursor loop with a whole-table UPDATE inside -- so the ladder goes down to a hundred
# rows, where such a gold still completes in seconds.
LADDER = (10000, 5000, 2000, 1000, 500, 200, 100, 50)
V1_BASE = 0.6   # the old scoring formula, 0.6 ** (candidate / gold), kept for reporting


@dataclass
class Role:
    """One procedure's measured runs."""

    ok: bool = True
    error: str = ""
    seconds: float = 0.0              # median over the repeats
    samples: list = field(default_factory=list)
    work: dict = field(default_factory=dict)   # first repeat; deterministic
    final_state: str = ""
    states_agree: bool = True         # every repeat ended in the same state
    scaled: dict = field(default_factory=dict)

    @property
    def spread(self) -> float:
        """max/min over the repeats: how much the clock moved on one procedure.

        The honest noise figure for this role in this session, and the number that says
        whether a ratio built from its median means anything.  Measured on the built
        tasks it runs 1.15x on PostgreSQL and up to 7.5x on Oracle XE, which is why a
        ratio threshold alone cannot decide `measurably slower`.
        """
        if len(self.samples) < 2 or not min(self.samples):
            return 1.0
        return max(self.samples) / min(self.samples)

    def as_record(self) -> dict:
        return {"ok": self.ok, "error": self.error[:400], "seconds": self.seconds,
                "samples": self.samples, "spread": round(self.spread, 4),
                "work": self.work,
                "final_state": self.final_state, "states_agree": self.states_agree}


@dataclass
class Comparison:
    roles: dict = field(default_factory=dict)   # name -> Role
    scale_rows: int = 0
    repeats: int = 0
    measure: str = ""                 # the backend's scalar work measure

    def __getitem__(self, name: str) -> Role:
        return self.roles[name]

    def speedup(self, slower: str, faster: str) -> float:
        """How many times faster `faster` ran than `slower`, by the clock."""
        return ratio(self.roles[slower].seconds, self.roles[faster].seconds)

    def work_ratio(self, more: str, less: str) -> float:
        key = self.measure
        return ratio(self.roles[more].work.get(key, 0), self.roles[less].work.get(key, 0))

    def separated(self, slower: str, faster: str) -> bool:
        """Was every measured run of `slower` slower than every measured run of `faster`?

        The distribution-free form of "measurably slower", and the one that survives a
        noisy clock.  A ratio of medians asks whether two point estimates differ; this
        asks whether the two sets of measurements overlap at all, which is the question a
        threshold is a proxy for.  It needs no tuning and it does not care how big the
        difference is -- only that no repeat of one was ever as slow as any repeat of the
        other.

        Checked against the three built B2 tasks it accepts the two whose clock ratios are
        2.14x and 1.97x and rejects the one at 1.12x, whose samples interleave -- the same
        task that only ever passed its build gate on the `work` counter.
        """
        first, second = self.roles.get(slower), self.roles.get(faster)
        if first is None or second is None:
            return False
        if not (first.ok and second.ok and first.samples and second.samples):
            return False
        return min(first.samples) > max(second.samples)

    def as_record(self) -> dict:
        return {"scale_rows": self.scale_rows, "repeats": self.repeats,
                "measure": self.measure,
                "roles": {name: role.as_record() for name, role in self.roles.items()}}


def ratio(numerator: float, denominator: float) -> float:
    if not denominator:
        return float("inf") if numerator else 1.0
    return numerator / denominator


def score_v1(candidate_seconds: float, gold_seconds: float) -> float:
    """The legacy B2 score: 0.6 ** (candidate / gold). Reported, not graded on."""
    if gold_seconds <= 0 or candidate_seconds < 0:
        return 0.0
    return V1_BASE ** (candidate_seconds / gold_seconds)


def compare(task: Task, procedures: dict[str, str], calls: list[str], *,
            scale_rows: int, repeats: int = 4,
            statement_timeout_ms: int = 30000) -> Comparison:
    """Measure every procedure `repeats` times on the same scaled data, rotating the order.

    A role that fails to create, or fails a call, on any repeat is reported not ok and is
    not measured further; the others still are, so a failed candidate still yields the
    gold's numbers for the record.
    """
    driver = backend(task.dialect)
    names = list(procedures)
    roles = {name: Role() for name in names}
    comparison = Comparison(roles=roles, scale_rows=scale_rows, repeats=repeats,
                            measure=getattr(driver, "WORK_MEASURE", ""))

    with _LOCK:
        for repeat in range(repeats):
            order = names[repeat % len(names):] + names[:repeat % len(names)]
            for name in order:
                role = roles[name]
                if not role.ok:
                    continue
                measured = driver.measure(task.database, task.preamble, procedures[name],
                                          calls, scale_rows=scale_rows,
                                          statement_timeout_ms=statement_timeout_ms)
                if measured.create_error is not None:
                    role.ok, role.error = False, f"did not create: {measured.create_error}"
                    continue
                if not measured.ok:
                    role.ok, role.error = False, f"failed a call: {measured.error}"
                    continue
                role.samples.append(round(measured.seconds, 6))
                if repeat == 0:
                    role.work = dict(measured.work)
                    role.final_state = measured.final_state
                    role.scaled = dict(measured.scaled)
                elif measured.final_state != role.final_state:
                    role.states_agree = False

    for role in roles.values():
        if role.ok and role.samples:
            role.seconds = round(statistics.median(role.samples), 6)
    return comparison


def choose_scale(task: Task, gold: str, calls: list[str], *, ladder=LADDER,
                 budget_seconds: float = 5.0,
                 statement_timeout_ms: int = 30000) -> tuple[int, dict]:
    """The largest rung of the ladder the gold completes within the budget.

    Returns (0, detail) when the gold cannot be measured at any rung -- a task that cannot
    be timed has no performance criterion and drops.  The rung is recorded on the task, so
    grading reproduces the same data size rather than the same seconds.
    """
    driver = backend(task.dialect)
    tried = {}
    # A rung the gold cannot fit is found faster with a timeout the size of the budget: a
    # single call that runs past the whole suite's budget has already failed the rung.
    probe_timeout = min(statement_timeout_ms, max(1000, int(budget_seconds * 1000)))
    with _LOCK:
        for rows in ladder:
            measured = driver.measure(task.database, task.preamble, gold, calls,
                                      scale_rows=rows,
                                      statement_timeout_ms=probe_timeout)
            if measured.create_error is not None:
                return 0, {"error": f"gold did not create: {measured.create_error}"}
            tried[rows] = {"ok": measured.ok, "seconds": round(measured.seconds, 4),
                           "error": measured.error[:200]}
            if measured.ok and measured.seconds <= budget_seconds:
                return rows, {"tried": tried, "scaled": measured.scaled,
                              "work": measured.work}
    return 0, {"tried": tried}
