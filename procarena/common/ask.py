"""One model call, parsed, journalled, retried on an unreadable reply.

Every single-turn T1 recipe, T3 itself, and every multi-turn operator does the same four
things around `client.complete`, and doing them in a dozen places is a dozen places for
the label to drift out of the trace.
"""

from __future__ import annotations

from . import replies
from .journal import Journal
from .llm import Client

PARSE_ATTEMPTS = 2


def ask(client: Client, journal: Journal, prompt: str, keys: tuple[str, ...], *,
        stage: str, label: str, effort: str, model: str | None = None,
        **fields) -> replies.Parsed:
    last: Exception | None = None
    for attempt in range(1, PARSE_ATTEMPTS + 1):
        reply = client.complete(prompt, model=model, effort=effort,
                                label=f"{label}.a{attempt}")
        # `parse_attempt` rather than `attempt`: a caller's own attempt counter (T3's
        # rewrite loop, A3's redraw loop) is a different number and both belong in the
        # trace.
        journal.call(stage, reply, label=label, parse_attempt=attempt, **fields)
        try:
            return replies.parse(reply.text, keys)
        except ValueError as error:
            last = error
            journal.event(f"{stage}_reject", label=label, parse_attempt=attempt,
                          reason=str(error))
    raise ValueError(f"{label}: no readable reply ({last})")


def text(client: Client, journal: Journal, prompt: str, key: str, *,
         stage: str, label: str, effort: str, **fields) -> str:
    parsed = ask(client, journal, prompt, (key,), stage=stage, label=label,
                 effort=effort, **fields)
    return replies.require(parsed, key)
