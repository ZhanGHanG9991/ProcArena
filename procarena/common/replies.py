"""Getting fields out of a model reply.

Every stage asks for a small JSON object and gets back JSON wrapped in a fence, in prose,
or -- occasionally -- JSON whose string values contain an unescaped quote, because the
values are PL/SQL and PL/SQL is full of quotes.  `parse` handles the first two with the
standard decoder and the third with a hand-rolled field scan, so one stray quote inside a
3,000-character procedure costs nothing instead of costing a Pro/high round trip.

The scan is deliberately a *fallback*, not the primary path: it cannot see structure the
decoder would have rejected for good reason, so a reply it recovers is reported through
`Parsed.repaired` and shows up in the trace.
"""

from __future__ import annotations

import json
import re
from dataclasses import dataclass

# Anchored, and greedy to the *last* fence.  A reply is either wrapped in a fence or it
# is not; a fence that starts somewhere in the middle is part of the payload.  That
# distinction only started to matter with the multi-turn stage, whose replies quote
# documents back -- a bug report containing a ```sql block used to be mistaken for the
# wrapper and everything around it thrown away.
_FENCE = re.compile(r"```(?:json)?\s*(.*)```\s*\Z", re.S)


@dataclass
class Parsed:
    data: dict
    repaired: bool = False


def _strip_fence(text: str) -> str:
    body = text.strip()
    if not body.startswith("```"):
        return text
    fenced = _FENCE.match(body)
    return fenced.group(1) if fenced else text


def _span(text: str) -> str:
    start, end = text.find("{"), text.rfind("}")
    if start == -1 or end == -1 or end < start:
        raise ValueError(f"no JSON object in reply: {text[:200]!r}")
    return text[start:end + 1]


def _scan_fields(blob: str, keys: tuple[str, ...]) -> dict:
    """Recover `keys` from a JSON-ish object whose string values may be mis-escaped.

    A value runs from the quote after `"key":` up to the last quote that is followed by
    a comma-and-next-key or by the object's closing brace.  Taking the *last* such quote
    is what makes an unescaped inner quote harmless: an inner `"` is never in that
    position, because real text follows it.
    """
    found: dict = {}
    for key in keys:
        opener = re.search(rf'"{re.escape(key)}"\s*:\s*', blob)
        if not opener:
            continue
        rest = blob[opener.end():]
        if rest[:1] != '"':  # non-string value: let the strict decoder's slice handle it
            literal = re.match(r"(true|false|null|-?\d+(?:\.\d+)?)", rest)
            if literal:
                found[key] = json.loads(literal.group(1))
            continue
        body = rest[1:]
        # Everything up to the structural end of this member.
        end = re.search(r'"\s*(?:,\s*"[A-Za-z_][\w]*"\s*:|}\s*$|}\s*[^"]*$)', body)
        raw = body[:end.start()] if end else body.rsplit('"', 1)[0]
        found[key] = (raw.replace('\\"', '"').replace("\\n", "\n")
                         .replace("\\t", "\t").replace("\\\\", "\\"))
    return found


def parse(text: str, keys: tuple[str, ...] = ()) -> Parsed:
    """Decode a reply, repairing string escaping only if the strict decoder refuses."""
    blob = _span(_strip_fence(text))
    try:
        # strict=False: models emit raw newlines inside JSON strings, and rejecting an
        # otherwise-valid reply over one control character is a wasted round trip.
        data = json.loads(blob, strict=False)
        if isinstance(data, dict):
            return Parsed(data)
    except json.JSONDecodeError:
        pass
    if not keys:
        raise ValueError(f"unparseable JSON reply: {text[:200]!r}")
    recovered = _scan_fields(blob, keys)
    if not recovered:
        raise ValueError(f"unparseable JSON reply: {text[:200]!r}")
    return Parsed(recovered, repaired=True)


def require(parsed: Parsed, key: str) -> str:
    value = parsed.data.get(key)
    if not isinstance(value, str) or not value.strip():
        raise ValueError(f"reply is missing a non-empty {key!r}")
    return value.strip()
