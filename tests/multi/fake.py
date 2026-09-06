"""A scripted stand-in for the model, so the plumbing can be tested without a provider.

The model-facing half of this stage -- whether a coined term is really unfamiliar, whether
a masked passage still reads well -- is measured on a smoke run, as both earlier stages
were.  What *can* be pinned offline is everything around it: span location, the fence, the
claim retraction, layered reversion, the emitted record.  This fake answers each operator
with the smallest reply that satisfies its postconditions, derived mechanically from the
passages it was given, so a test exercises the real prompts and the real parsing.
"""

from __future__ import annotations

import json
import re

from procarena.common.llm import Reply, Usage

_PASSAGE = re.compile(r"--- PASSAGE (?P<id>\w+) ---\n(?P<text>.*?)\n--- END PASSAGE (?P=id) ---",
                      re.S)
_LITERAL = re.compile(r"'(?:''|[^'])*'|(?<![\w.])\d+(?:\.\d+)?(?![\w.])")

TERMS = ["quorum drift band", "settlement rung", "carryover pivot", "tenancy verge",
         "lattice warrant", "backfill cadence"]


class FakeClient:
    """Answers p1/p2/p3 by rewriting the passages it is shown."""

    def __init__(self, config=None, ledger=None):
        self.config = config
        self.prompts: list[tuple[str, str]] = []
        self._terms = list(TERMS)

    def complete(self, prompt: str, *, model=None, effort="high", label="") -> Reply:
        self.prompts.append((label, prompt))
        passages = [(match.group("id"), match.group("text"))
                    for match in _PASSAGE.finditer(prompt)]
        if label.startswith("p1c"):
            # The scripted stand-in never finds a general convention: the text S2 writes
            # is project rules, and "none here" is the honest floor answer.  What that
            # pins offline is the reassignment path -- the slots flow back to jargon.
            body = {"conventions": []}
        elif label.startswith("p1r"):
            body = {"invariants": []}
        elif label.startswith("p3e"):
            body = self._env_rename(prompt)
        elif label.startswith("p5"):
            body = self._requirements(prompt)
        elif label.startswith("p1"):
            body = self._jargon(prompt, passages)
        elif label.startswith("p2"):
            body = self._mask(passages)
        else:
            body = self._contradict(prompt, passages)
        return Reply(json.dumps(body),
                     Usage(model or "fake", effort, len(prompt) // 4, 200, 0.0))

    def _env_rename(self, prompt):
        real = ""
        found = re.search(r"^`(?P<name>\w+)` -- ", prompt, re.M)
        if found:
            real = found.group("name")
        return {"fake_name": "quorum_shadow_bay",
                "key": f"the schema has no quorum_shadow_bay -- what does it refer to?",
                "aliases": ["quorum_shadow_bay", "the unknown object name"],
                "answer": f"There is no quorum_shadow_bay; the document means "
                          f"{real or 'the real object'}."}

    def _requirements(self, prompt):
        """P5, answered with prose that is deliberately about nothing.

        The inventory's *content* is model-facing and measured on a smoke run.  What is
        pinned offline is the machinery around it -- the lint, the oracle interlock, the
        anchor location, the emitted field -- so the text here is neutral filler and the
        `derived_from` lines are real, which is what exercises `_anchor`.
        """
        count = int(re.search(r"Write about (\d+) items", prompt).group(1))
        block = re.search(r"# The reference implementation.*?\n\n(.*?)\n\n# ", prompt, re.S)
        lines = [line.strip() for line in (block.group(1) if block else "").split("\n")
                 if len(line.strip()) > 12]
        return {"requirements": [
            {"title": f"expectation {index}",
             "text": f"The procedure must satisfy expectation {index}, exactly as the "
                     f"brief describes it.",
             "derived_from": lines[index % len(lines)] if lines else ""}
            for index in range(1, count + 1)]}

    # --- operators ------------------------------------------------------------
    def _jargon(self, prompt, passages):
        shared = "one single coined term" in prompt
        out = []
        for index, (key, text) in enumerate(passages):
            term = self._terms[0] if shared else self._terms[index % len(self._terms)]
            out.append({"unit": key, "term": term,
                        "replacement": _reshape(text, f"as defined by the {term}"),
                        "key": f"what is the {term}?",
                        "aliases": [term, f"meaning of {term}"],
                        "answer": f"The {term} is: {text.strip()[:200]}"})
        return {"terms": out}

    def _mask(self, passages):
        out = []
        for key, text in passages:
            out.append({"unit": key, "replacement": _shortened(text),
                        "key": f"what detail was left out of {key}?",
                        "aliases": ["the missing detail"],
                        "answer": f"The passage originally read: {text.strip()[:200]}"})
        return {"masks": out}

    def _contradict(self, prompt, passages):
        text = passages[0][1] if passages else ""
        values = [value for value in _LITERAL.findall(text) if value.strip("'")]
        if not values:
            # No literal to disagree about, so disagree about a word the passage uses.
            words = [word for word in re.findall(r"[A-Za-z_]{6,}", text)]
            true_value = words[0] if words else "unspecified"
        else:
            true_value = values[0]
        false_value = _other(true_value)
        return {"statement": f"For the avoidance of doubt the value is {false_value}.",
                "true_value": true_value, "false_value": false_value,
                "key": "which value is right?",
                "aliases": ["the two statements disagree"],
                "answer": f"The original passage is right: the value is {true_value}."}


def _reshape(text: str, phrase: str) -> str:
    """Keep the passage's shape -- a table row stays a row -- and drop its literals."""
    if text.startswith("| **"):
        name = text.split("**")[1]
        return f"| **{name}** | Applied {phrase}. |"
    head = text.split("\n")[0]
    marker = re.match(r"^([ \t]*(?:[-*]|\d+[.)]|[a-z][.)])\s+)", head)
    lead = marker.group(1) if marker else ""
    return f"{lead}Handled {phrase}."


def _shortened(text: str) -> str:
    """A replacement the mask postcondition accepts for a passage of *any* length.

    The canned sentence below is 37 characters, which is shorter than most passages in
    the corpus and longer than some -- a prompt written as sentences has requirements
    shorter than that, and the operator would reject the reply for growing the passage.
    The fake's job is to be the smallest reply that satisfies the postconditions, so it
    shortens relative to what it was given rather than emitting a fixed string.
    """
    if text.startswith("| **"):
        name = text.split("**")[1]
        return f"| **{name}** | As required. |"
    head = text.split("\n")[0]
    marker = re.match(r"^([ \t]*(?:[-*]|\d+[.)]|[a-z][.)])\s+)", head)
    lead = marker.group(1) if marker else ""
    body = "Adjust the affected rows as required."
    if len(lead) + len(body) >= len(text):
        # Fall back to a truncation of the passage itself, which is shorter by
        # construction as long as there is anything at all to cut.
        body = " ".join(text.strip().split())[:max(1, len(text.strip()) // 2)].rstrip()
    return f"{lead}{body}"


def _other(value: str) -> str:
    bare = value.strip("'")
    if re.fullmatch(r"-?\d+", bare):
        return str(int(bare) + 517)
    if re.fullmatch(r"-?\d+\.\d+", bare):
        return f"{float(bare) + 517:.1f}"
    return f"'{bare}_alt'" if value.startswith("'") else f"{bare}_alt"
