"""The Selector: complete information in, one integer out.

Design 4.  Unlike F2 it holds the whole task -- the parent single-turn specification and
the gold -- so it is always in a position to decide, and "None of the following are
correct" is always a claim it can make honestly.  What bounds it is not what it reads but
what it can say: one number.

It runs the *same* matcher F2 uses, on the same key list, for one reason only: attribution.
The index it returns is worth nothing to the record unless the record knows which oracle
entry the solver was asking about, and a question that matches nothing is a fact about how
the tool is being used, which is why `off_oracle` is counted rather than refused.
"""

from __future__ import annotations

from dataclasses import dataclass

from ..common.ask import ask
from ..common.journal import Journal
from ..common.llm import Client
from . import prompts


@dataclass
class Choice:
    index: int
    options: list
    entry_id: str = ""          # the oracle entry the question was about, if any
    conflict_noted: bool = False
    status: str = ""            # revealed | refuted | off_oracle


class Selector:
    def __init__(self, task, client: Client, journal: Journal, matcher, *,
                 model: str = "", effort: str = "high", cnt: int = 5) -> None:
        self.task = task
        self.client = client
        self.journal = journal
        self.matcher = matcher          # Simulator._match, so both doors match alike
        self.model = model or None
        self.effort = effort
        self.cnt = max(2, int(cnt))

    def options_for(self, supplied: list) -> list:
        """Option 1 is the harness's, always, and it counts toward `cnt`."""
        readings = [str(item).strip() for item in (supplied or []) if str(item).strip()]
        return [prompts.NONE_OF_THE_ABOVE, *readings][:self.cnt]

    def choose(self, question: str, supplied: list, *, step: int = 0) -> Choice:
        options = self.options_for(supplied)
        parsed = ask(self.client, self.journal,
                     prompts.render(prompts.SELECTOR,
                                    context=self.task.complete_view(),
                                    question=question,
                                    options=prompts.option_list(options)),
                     ("index",), stage="selector", label=f"sel.s{step}",
                     effort=self.effort, model=self.model, task=self.task.task_id)
        index = _index(parsed.data.get("index"), len(options))

        entry_id, conflict = self._attribute(question, supplied, step)
        if not entry_id:
            status = "off_oracle"
        elif index >= 2:
            status = "revealed"
        else:
            status = "refuted"
        return Choice(index, options, entry_id, conflict, status)

    def _attribute(self, question: str, supplied: list, step: int) -> tuple[str, bool]:
        # The options are part of the question: "is it A or B" is the same enquiry
        # whether the alternatives are in the sentence or in the list below it.
        full = question + "\n" + "\n".join(str(item) for item in (supplied or []))
        matched, _ = self.matcher(full, step)
        if not matched:
            return "", False
        first = matched[0]
        return first["id"], bool(first.get("conflict_noted"))


def _index(raw, count: int) -> int:
    """Out of range, unparseable or missing all mean the same thing: option 1.

    Option 1 is the safe wrong answer -- it withholds rather than asserting a reading is
    right -- so a malformed reply degrades into telling the solver nothing rather than
    into telling it something false.
    """
    try:
        value = int(str(raw).strip())
    except (TypeError, ValueError):
        return 1
    return value if 1 <= value <= count else 1
