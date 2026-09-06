"""The user simulator: F1, then F2, then -- if enabled -- one of three fallbacks.

One call, one reply, and **no state between calls**.  The simulator does not remember what
it has already told the solver, because a memory would let its answers get shorter, and an
answer that gets shorter is a signal about how much is left to find.

The division of labour is design 2:

* F2 is bounded by the oracle, and that bound is the measurement -- what the solver can
  learn by asking is exactly what the construction stage recorded and verified;
* a fallback answers what F2 could not place, and every one of its answers is therefore
  information the construction stage never recorded.  All three are off by default and all
  three are separately reported conditions.

The three differ in what they hold, and that is the whole of design 3.3a:

* **`loc`** holds `task.available_requirements()` and has never seen the gold.  The gold
  was read once, at construction time, by a stage that emitted prose and checked it for
  code.  Two calls: a router that sees only the items' titles, and a writer that sees the
  text of the items the router chose.  What the writer produces is linted again here,
  because a prompt is not a guarantee.
* **`gold`** is F3: the complete task, gold included, told never to quote code.
* **`snippet`** is the same context with that instruction reversed -- BIRD-INTERACT's LOC,
  which answers by handing back the fragment of the reference solution the question is
  about.  It is kept so the difference between the two designs can be measured on the same
  probe set rather than argued.

Two rules here are the fixes of design 1, and both are small on purpose:

* a contradiction entry is answered only when the question shows the solver has seen both
  sides, and a suppressed one is **not** forwarded to any fallback (all three would hand
  it over);
* there is exactly **one** non-answer string, because choosing between two of them would
  need to know whether the perturbed document still states the fact, and F2 has never seen
  the perturbed document.  `LOC_REFUSAL` is not a second one: it answers a question about
  the division of labour, which the solver already knows, so it distinguishes nothing.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field

from ..common.ask import ask
from ..common.journal import Journal
from ..common.llm import Client
from ..multi import requirements as req_module
from . import prompts

# `off` is the measurement. The rest are conditions.
FALLBACKS = ("off", "loc", "gold", "snippet")
LOC_MODES = ("generative", "extract")


@dataclass
class Answer:
    """One `ask_user` result: what the solver sees, and what it cost the oracle."""

    text: str
    admitted: bool = True
    revealed: list = field(default_factory=list)      # entry ids answered
    suppressed: list = field(default_factory=list)    # C entries the solver had not noticed
    unmatched: list = field(default_factory=list)     # recordings F2 could not place
    fallback_answers: int = 0
    reason: str = ""                                  # F1's, when it rejects
    parts: list = field(default_factory=list)         # for the transcript
    # The loc channel's own accounting.  `blocked` is the one to watch: it counts answers
    # the lint refused to let out, which is the rate at which the writer reached for
    # something it should not have.
    loc_answers: int = 0
    loc_refused: int = 0
    loc_blocked: int = 0
    loc_none: int = 0
    loc_items: list = field(default_factory=list)     # inventory ids the reply drew on


class Simulator:
    def __init__(self, task, client: Client, journal: Journal, *,
                 gate: bool = True, fallback: str = "off",
                 loc_mode: str = "generative",
                 model: str = "", fallback_model: str = "", loc_model: str = "",
                 effort: str = "high") -> None:
        self.task = task
        self.client = client
        self.journal = journal
        self.gate = gate
        # `True`/`False` still mean what they meant: the flag was a boolean before there
        # was more than one way to fall back, and old callers and old records say `on`.
        if isinstance(fallback, bool):
            fallback = "gold" if fallback else "off"
        if fallback not in FALLBACKS:
            raise ValueError(f"unknown fallback: {fallback!r} (one of {FALLBACKS})")
        self.fallback = fallback
        self.loc_mode = loc_mode
        self.model = model or None
        self.fallback_model = fallback_model or None
        self.loc_model = loc_model or None
        self.effort = effort
        self._private: set | None = None
        self._blocked = 0

    @property
    def private(self) -> set:
        """The tokens no answer may contain, computed once per episode.

        The same set the construction stage linted the inventory with, rebuilt from what
        this episode actually loaded.  It is the reason `loc` does not have to be trusted:
        the inventory is clean by construction, and anything the writer adds to it is
        checked against the gold's own vocabulary before the solver sees it.
        """
        if self._private is None:
            self._private = req_module.private_tokens(
                self.task.gold_plsql,
                schema_text=(self.task.db_context or {}).get("schema_text", ""),
                public=[self.task.prompt, *self.task.materials.values()])
        return self._private

    # --- the whole of ask_user ------------------------------------------------
    def ask(self, question: str, *, step: int = 0) -> Answer:
        question = (question or "").strip()
        if not question:
            return Answer(prompts.GATE_REJECTION, admitted=False, reason="empty question")

        if self.gate and not self._admit(question, step):
            return Answer(prompts.GATE_REJECTION, admitted=False, reason="too broad")

        matched, unmatched = self._match(question, step)
        answered, suppressed = [], []
        for item in matched:
            entry = self.task.entry(item["id"])
            if entry is None:
                continue
            if entry.op == "contradiction" and not item.get("conflict_noted"):
                # Design 1.1: the solver is asking what the value is, with no sign of
                # having noticed that the document says it twice and disagrees with
                # itself. Answering here would hand back the discrimination the operator
                # exists to make. It is not forwarded to a fallback either -- all three
                # would answer it, and `loc`'s interlock is the second line, not the first.
                suppressed.append(entry.id)
                continue
            answered.append(entry)

        replies = [entry.answer.strip() for entry in answered]
        fallback = 0
        loc = _loc_stats()
        if unmatched and self.fallback in ("gold", "snippet"):
            extra = self._fallback(unmatched, step)
            fallback = sum(1 for text in extra if text != prompts.NON_ANSWER)
            replies.extend(extra)
        elif unmatched and self.fallback == "loc":
            extra = self._loc(unmatched, step, loc)
            fallback = loc["answers"]
            replies.extend(extra)

        # A `loc` route of `none` is a question nothing answered, so it counts as
        # outstanding exactly as an unmatched part does with the fallback off.  A refusal
        # does not: it *is* the answer to what was asked.
        outstanding = (bool(suppressed)
                       or (bool(unmatched) and self.fallback == "off")
                       or bool(loc["none"]))
        if outstanding or not replies:
            replies.append(prompts.NON_ANSWER)

        return Answer(
            text="\n\n".join(replies),
            revealed=[entry.id for entry in answered],
            suppressed=suppressed,
            unmatched=list(unmatched),
            fallback_answers=fallback,
            parts=matched,
            loc_answers=loc["answers"], loc_refused=loc["refused"],
            loc_blocked=loc["blocked"], loc_none=loc["none"],
            loc_items=list(loc["items"]),
        )

    # --- F1 -------------------------------------------------------------------
    def _admit(self, question: str, step: int) -> bool:
        parsed = ask(self.client, self.journal,
                     prompts.render(prompts.F1, question=question),
                     ("admit", "reason"), stage="f1", label=f"f1.s{step}",
                     effort="low", model=self.model, task=self.task.task_id)
        # An unreadable or missing verdict admits: a gate that fails closed turns a
        # provider hiccup into a task the solver cannot ask questions about.
        return bool(parsed.data.get("admit", True))

    # --- F2 -------------------------------------------------------------------
    def _match(self, question: str, step: int) -> tuple[list, list]:
        parsed = ask(self.client, self.journal,
                     prompts.render(prompts.F2, question=question,
                                    entries=prompts.entry_list(self.task.oracle)),
                     ("matched", "unmatched"), stage="f2", label=f"f2.s{step}",
                     effort=self.effort, model=self.model, task=self.task.task_id)

        known = {entry.id for entry in self.task.oracle}
        matched, seen = [], set()
        for item in parsed.data.get("matched") or []:
            if not isinstance(item, dict):
                continue
            entry_id = _entry_id(str(item.get("id", "")), known)
            if not entry_id or entry_id in seen:
                continue
            seen.add(entry_id)
            matched.append({"id": entry_id,
                            "part": str(item.get("part", "")).strip(),
                            "conflict_noted": bool(item.get("conflict_noted"))})

        for entry in self._terms(question):
            if entry.id not in seen:
                seen.add(entry.id)
                matched.append({"id": entry.id, "part": entry.term,
                                "conflict_noted": False, "via": "term"})

        unmatched = [str(item).strip() for item in (parsed.data.get("unmatched") or [])
                     if str(item).strip()]
        return matched, unmatched

    def _terms(self, question: str) -> list:
        """Design 5.1 layer 1: the coined term itself, matched deterministically.

        Free, and it is the layer that must not be allowed to depend on a model call
        going well -- a solver that quotes the term back is asking the one question the
        oracle is guaranteed to have.  An environment contradiction's wrong name works
        the same way: a solver that quotes the name the schema cannot resolve is asking
        for exactly the mapping the entry records.
        """
        hits = []
        for entry in self.task.oracle:
            term = entry.term if entry.op == "jargon" else (
                entry.restores.get("fake", "") if entry.op == "env_contradiction" else "")
            if not term:
                continue
            if re.search(rf"(?<!\w){re.escape(term)}(?!\w)", question, re.I):
                hits.append(entry)
        return hits

    # --- F3, and the BIRD-INTERACT baseline it shares a context with -----------
    def _fallback(self, questions: list, step: int) -> list:
        """The complete-information fallbacks. `snippet` is the same call, told to quote.

        Both hold `complete_view()`, and both are separately reported for that reason.
        The only difference is the prompt, which is the point of having both: it isolates
        "what a fallback is told" from "what a fallback holds", and the pair of them
        isolates that in turn from `loc`, which holds nothing.
        """
        stage = "f3" if self.fallback == "gold" else "snippet"
        template = prompts.F3 if self.fallback == "gold" else prompts.F3_SNIPPET
        parsed = ask(self.client, self.journal,
                     prompts.render(template, context=self.task.complete_view(),
                                    questions=prompts.numbered(questions)),
                     ("answers",), stage=stage, label=f"{stage}.s{step}",
                     effort=self.effort, model=self.fallback_model,
                     task=self.task.task_id)
        return _answers(parsed.data.get("answers"), len(questions))

    # --- loc: route, then write, then check ------------------------------------
    def _loc(self, questions: list, step: int, stats: dict) -> list:
        """Design 3.3a. Two calls plus a lint, over an inventory and nothing else."""
        self._blocked = 0
        available = self.task.available_requirements()
        if not available:
            # Nothing to answer from is not a failure and not a refusal: it is the same
            # position the fallback-off condition is in, and it gets the same reply.
            stats["none"] += len(questions)
            return []

        routes = self._loc_route(questions, available, step)
        wanted: dict = {}
        replies: list = []
        for index, route in enumerate(routes):
            if route["route"] == "refuse":
                stats["refused"] += 1
                replies.append(prompts.LOC_REFUSAL)
            elif route["route"] == "items" and route["items"]:
                wanted[index] = route["items"]
            else:
                stats["none"] += 1

        if not wanted:
            return _dedupe(replies)

        chosen = [item for item in available
                  if item.id in {i for ids in wanted.values() for i in ids}]
        stats["items"] = [item.id for item in chosen]
        asked = [questions[index] for index in sorted(wanted)]

        if self.loc_mode == "extract":
            # The ablation: no writing at all, the way an oracle answer is rendered.  The
            # inventory was linted at construction time, so this path has no generative
            # surface for anything to escape through.
            written = ["\n\n".join(item.text.strip() for item in chosen
                                   if item.id in wanted[index])
                       for index in sorted(wanted)]
        else:
            written = self._loc_write(asked, chosen, step)

        for text in written:
            if text == prompts.NON_ANSWER:
                # Not appended: the single trailing non-answer `ask` adds covers every
                # unanswered part at once, which is design 1.2 and the reason there is
                # only ever one of them in a reply.
                stats["none"] += 1
            else:
                stats["answers"] += 1
                replies.append(text)
        stats["blocked"] += self._blocked
        return _dedupe(replies)

    def _loc_route(self, questions: list, available: list, step: int) -> list:
        parsed = ask(self.client, self.journal,
                     prompts.render(prompts.LOC_ROUTE,
                                    items=prompts.requirement_list(available),
                                    questions=prompts.numbered(questions)),
                     ("routes",), stage="loc_route", label=f"loc.r.s{step}",
                     effort=self.effort, model=self.model, task=self.task.task_id)
        known = {item.id for item in available}
        out = []
        for index in range(len(questions)):
            raw = (parsed.data.get("routes") or [])
            item = raw[index] if index < len(raw) and isinstance(raw[index], dict) else {}
            route = str(item.get("route", "")).strip().lower()
            ids = [_entry_id(str(value), known)
                   for value in (item.get("items") or []) if str(value).strip()]
            ids = [value for value in dict.fromkeys(ids) if value]
            # An unreadable route is `none`, not a refusal and not a guess: the safe
            # failure here is the one that hands nothing over.
            out.append({"route": route if route in ("items", "refuse", "none") else "none",
                        "items": ids, "kind": str(item.get("kind", "")).strip()})
        return out

    def _loc_write(self, questions: list, chosen: list, step: int) -> list:
        """One call, then the lint, then one retry, then the non-answer.

        The retry is not politeness.  A writer told only that it leaked writes the same
        sentence again; told which token it used, it writes the sentence without it, and
        that is the difference between a channel that mostly works and one that has an
        enforced floor.
        """
        self._blocked = 0
        written = self._loc_call(questions, chosen, step, "", 1)
        dirty = {index: problem
                 for index, problem in enumerate(self._lint_all(written))
                 if problem}
        if dirty:
            note = "; ".join(sorted(set(dirty.values())))
            retried = self._loc_call(questions, chosen, step, note, 2)
            for index, problem in dirty.items():
                candidate = retried[index]
                if req_module.lint(candidate, self.private) or candidate == written[index]:
                    written[index] = prompts.NON_ANSWER
                    self._blocked += 1
                    self.journal.event("loc_blocked", step=step, question=questions[index],
                                       reason=problem[:200])
                else:
                    written[index] = candidate
        return written

    def _loc_call(self, questions: list, chosen: list, step: int, note: str,
                  attempt: int) -> list:
        prompt = prompts.render(prompts.LOC_ANSWER,
                                items=prompts.requirement_texts(chosen),
                                questions=prompts.numbered(questions))
        if note:
            prompt += (f"\n# One more thing\n\nA previous draft was rejected because it "
                       f"{note} Say it in ordinary words instead.\n")
        parsed = ask(self.client, self.journal, prompt, ("answers",),
                     stage="loc_answer", label=f"loc.g{attempt}.s{step}",
                     effort=self.effort, model=self.loc_model, task=self.task.task_id)
        return _answers(parsed.data.get("answers"), len(questions))

    def _lint_all(self, written: list) -> list:
        return ["" if text == prompts.NON_ANSWER
                else req_module.lint(text, self.private) for text in written]


def _loc_stats() -> dict:
    """One call's loc counters. A function rather than a constant to copy: a shallow copy
    of a dict holding a list shares the list, and this one is appended to."""
    return {"answers": 0, "refused": 0, "blocked": 0, "none": 0, "items": []}



# Every id the harness hands out, so a reply that writes `entry S1` or `note N2` is read
# rather than dropped.  It was `[JMC]` and silently lost the knowledge operators' own
# prefixes, which is why S and R entries never matched a quoted id.
_ID = re.compile(r"\b([JSRMCEN]\d+)\b", re.I)


def _answers(payload, count: int) -> list:
    """A reply's per-question answers, padded and truncated to the questions asked."""
    answers = []
    for item in payload or []:
        text = str(item.get("answer", "")).strip() if isinstance(item, dict) else ""
        answers.append(text or prompts.NON_ANSWER)
    while len(answers) < count:
        answers.append(prompts.NON_ANSWER)
    return answers[:count]


def _dedupe(replies: list) -> list:
    """One refusal is a reply; three identical refusals is a wall of text."""
    seen, out = set(), []
    for text in replies:
        if text in seen:
            continue
        seen.add(text)
        out.append(text)
    return out


def _entry_id(raw: str, known: set) -> str:
    """`J1`, `"J1"`, `entry J1`, `j1` -- all the same entry."""
    candidate = raw.strip().strip('"').strip()
    if candidate in known:
        return candidate
    match = _ID.search(candidate)
    if match:
        upper = match.group(1).upper()
        if upper in known:
            return upper
    return ""
