"""Offline stand-ins for the two models an episode contains.

The construction stage's best decision was a fake model that answered each operator with
the smallest reply satisfying its postconditions; it found seven bugs before a cent was
spent and then stayed as a test.  An episode has *two* models in it, so the trick applies
twice: a fake harness lets the toolkit, the session and the loop be exercised with no API
key, and a fake solver lets the simulator be driven with questions whose correct match is
known in advance.

The fake solver marks its questions with `[[J1]]`-style tags.  That is not a shortcut past
matching -- matching is what the *live* run exercises -- it is what makes the offline test
deterministic, so a failure here is always a harness bug and never a model having an off
day.
"""

from __future__ import annotations

import json
import re

from procarena.common.llm import Reply, ToolCall, Turn, Usage

_NO_USAGE = Usage("fake", "none", 0, 0, 0.0)

# The token statistics need a fake that actually bills something, and the two sides have
# to be told apart in the record, so the solver's numbers and the harness's are made
# distinguishable rather than merely non-zero.  `role` matters: it is what separates the
# solver's spend from the harness's, and getting it wrong is the failure the per-task
# block exists to prevent.
SOLVER_IN, SOLVER_OUT = 1000, 100
HARNESS_IN, HARNESS_OUT = 7, 3


def solver_usage(turn: int) -> Usage:
    """One solver turn's bill, growing with the turn as a real transcript does."""
    return Usage("fake-solver", "high", SOLVER_IN * turn, SOLVER_OUT, 0.0,
                 role="solver", cached_input_tokens=SOLVER_IN * (turn - 1),
                 cache_source="reported")


def harness_usage() -> Usage:
    return Usage("fake-harness", "low", HARNESS_IN, HARNESS_OUT, 0.0, role="simulator")


class FakeHarness:
    """F1, F2, the three fallbacks and the Selector, answered from the prompt alone.

    The loc channel is scripted the same way F2 is: a recording tagged `((N1))` routes to
    that item, `<<refuse>>` refuses, and anything else routes to `none`.  `leak` makes the
    writer produce code, which is how the lint's retry-then-block path is exercised
    without a model that has to be persuaded to misbehave.
    """

    def __init__(self, *, admit: bool = True, selector_index: int = 2,
                 leak: bool = False, leak_twice: bool = True) -> None:
        self.admit = admit
        self.selector_index = selector_index
        self.leak = leak
        self.leak_twice = leak_twice
        self.prompts: list = []

    def complete(self, prompt: str, *, model=None, effort="high", label="") -> Reply:
        self.prompts.append((label, prompt))
        question = _section(prompt)
        if "is this a question a colleague could actually answer" in prompt:
            return _reply({"admit": self.admit, "reason": "fake"})
        if "# The prepared questions" in prompt:
            return _reply(self._match(prompt, question))
        if "# Your notes" in prompt and "You are deciding, for each question" in prompt:
            return _reply(self._route(prompt))
        if "# Your notes" in prompt:
            return _reply(self._write(prompt, label))
        if "You are the developer who wrote the specification" in prompt:
            return _reply(self._answers(prompt, "F3 says"))
        if "You are the author of the task below" in prompt:
            return _reply(self._answers(prompt, "SNIPPET says"))
        if "Pick the reading" in prompt:
            return _reply({"index": self.selector_index})
        raise AssertionError(f"the fake harness was handed an unknown prompt: {label}")

    @staticmethod
    def _match(prompt: str, question: str) -> dict:
        available = set(re.findall(r"^\[([JSRMCE]\d+)\]", prompt, re.M))
        tagged = [item for item in re.findall(r"\[\[([JSRMCE]\d+)\]\]", question)
                  if item in available]
        noted = "CONFLICT" in question
        matched = [{"id": item, "part": f"about {item}", "conflict_noted": noted}
                   for item in tagged]
        unmatched = re.findall(r"\{\{(.+?)\}\}", question)
        return {"matched": matched, "unmatched": unmatched}

    @staticmethod
    def _route(prompt: str) -> dict:
        available = set(re.findall(r"^\[(N\d+)\]", prompt, re.M))
        routes = []
        for asked in _asked(prompt):
            wanted = [item for item in re.findall(r"\(\((N\d+)\)\)", asked)
                      if item in available]
            if "<<refuse>>" in asked:
                routes.append({"question": asked, "route": "refuse", "items": [],
                               "kind": "code"})
            elif wanted:
                routes.append({"question": asked, "route": "items", "items": wanted})
            else:
                routes.append({"question": asked, "route": "none", "items": []})
        return {"routes": routes}

    def _write(self, prompt: str, label: str) -> dict:
        first = label.endswith("g1") or ".g1." in label
        if self.leak and (first or self.leak_twice):
            body = "Set v_leaked := 1 for each affected row."
        else:
            body = "loc says: the requirement is as noted."
        return {"answers": [{"question": asked, "answer": body}
                            for asked in _asked(prompt)]}

    @staticmethod
    def _answers(prompt: str, prefix: str) -> dict:
        return {"answers": [{"question": asked, "answer": f"{prefix}: {asked}"}
                            for asked in _asked(prompt)]}


class FakeSolver:
    """A scripted tool-call sequence: one call per turn, or a list for a multi-call turn."""

    def __init__(self, script: list) -> None:
        self.script = list(script)
        self.turns = 0

    def converse(self, messages, tools, *, model=None, effort="high", label="",
                 tool_choice="auto") -> Turn:
        self.turns += 1
        usage = solver_usage(self.turns)
        if not self.script:
            return Turn("nothing left to do", [], usage, "stop", {"role": "assistant"})
        entry = self.script.pop(0)
        wanted = entry if isinstance(entry, list) else [entry]
        calls = [ToolCall(f"call_{self.turns}_{index}", name, json.dumps(arguments))
                 for index, (name, arguments) in enumerate(wanted, 1)]
        return Turn("", calls, usage, "tool_calls",
                    {"role": "assistant", "content": "",
                     "tool_calls": [{"id": call.id, "type": "function",
                                     "function": {"name": call.name,
                                                  "arguments": call.arguments}}
                                    for call in calls]})


def _reply(payload: dict) -> Reply:
    return Reply(json.dumps(payload), harness_usage())


def _asked(prompt: str) -> list:
    """The numbered questions under a `# The questions` heading."""
    block = re.search(r"^# The questions\s*\n(.*?)(?=\n# |\Z)", prompt, re.S | re.M)
    return re.findall(r"^\d+\. (.+)$", block.group(1) if block else "", re.M)


def _section(prompt: str) -> str:
    """Whatever the prompt put under its question heading."""
    match = re.search(r"^# (?:The question|The developer's question|"
                      r"What the developer is unsure about)\s*\n(.*?)(?=\n# |\Z)",
                      prompt, re.S | re.M)
    return match.group(1).strip() if match else ""


class FakeSession:
    """The database, minus the database. Enough for the loop; not a substitute for it."""

    def __init__(self) -> None:
        self.executed: list = []
        self.compiled: list = []
        self.resets = 0

    def execute(self, sql: str) -> dict:
        self.executed.append(sql)
        return {"ok": True, "columns": ["a"], "rows": [["1"]], "truncated": False}

    def compile(self, code: str) -> dict:
        self.compiled.append(code)
        return {"ok": True, "error": ""}

    def sample(self, table: str, limit: int) -> dict:
        return {"ok": True, "columns": ["a"], "rows": [["1"]] * limit,
                "truncated": False}

    def reset(self) -> None:
        self.resets += 1

    def close(self) -> None:
        pass
