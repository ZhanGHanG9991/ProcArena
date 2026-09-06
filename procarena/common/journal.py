"""A per-task event log, written as it happens rather than assembled at the end.

Every model call, gate decision and call-suite attempt lands in `trace/<task_id>.jsonl`
while the task is still running.  That is what makes a failed run diagnosable: a task that
dies in S3 after twenty minutes has already written its S1 rounds and its S2 prompt to
disk, and a run that is killed halfway leaves a complete record of everything that
finished.

It is also **the** per-task token accounting point, and it is the natural one: the run's
`Ledger` is shared by every worker thread, so a difference taken across one task's
lifetime there measures the whole pool rather than the task.  A `Journal` is already
per-task and already sees every model call, so it carries a `Ledger` of its own and each
call lands in both -- the run's, and this task's.
"""

from __future__ import annotations

import json
import threading
import time
from pathlib import Path

from .llm import Ledger, Usage


class Journal:
    def __init__(self, path: Path) -> None:
        self.path = path
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self._lock = threading.Lock()
        self._started = time.time()
        # This task's own spend, and nobody else's. See the module docstring.
        self.tokens = Ledger()
        self.cached_calls = 0

    def event(self, kind: str, **fields) -> None:
        payload = {"t": round(time.time() - self._started, 2), "kind": kind, **fields}
        line = json.dumps(payload, ensure_ascii=False, default=str)
        with self._lock:
            with self.path.open("a", encoding="utf-8") as handle:
                handle.write(line + "\n")

    @property
    def cost(self) -> float:
        """This task's spend in USD. Kept as a bare float because three build pipelines
        read it straight into their `Outcome.cost_usd`."""
        return self.tokens.cost

    def call(self, stage: str, reply, *, label: str = "", **fields) -> None:
        """Record one model call's cost and shape, never its prompt or its full reply.

        The prompts are reconstructible from prompts.py plus the record; the replies are
        kept where they matter (the emitted record carries every rule and the final
        prompt).  Writing both here would triple the run's disk for no new information.

        `reply` is anything carrying a `.usage` -- a `Reply` from a builder stage or a
        `Turn` from the episode's solver, which is the whole reason the episode's own token
        statistics need no second mechanism.
        """
        for burned in getattr(reply, "wasted", None) or []:
            self.usage(burned, stage=stage, label=label, wasted=True)
        if reply.usage is not None:
            self.usage(reply.usage, stage=stage, label=label, **fields)

    def usage(self, usage: Usage, *, stage: str, label: str = "",
              **fields) -> None:
        """Book one `Usage` against this task, and write its trace line."""
        if usage.cached:
            # A disk-cache replay costs this run nothing and is deliberately absent from
            # both ledgers; counted here so a cached run is not silently indistinguishable
            # from a cheap one.
            with self._lock:
                self.cached_calls += 1
        else:
            self.tokens.add(usage)
        self.event(
            "model_call", stage=stage, label=label,
            model=usage.model, effort=usage.effort,
            input_tokens=usage.input_tokens,
            output_tokens=usage.output_tokens,
            cached_input_tokens=usage.cached_input_tokens,
            cache_source=usage.cache_source,
            seconds=round(usage.seconds, 1),
            cost_usd=round(usage.cost, 5),
            **fields,
        )
