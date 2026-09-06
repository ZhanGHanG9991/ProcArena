"""The oracle: the key-value record of every perturbation, and the rules it must obey.

This is the deliverable the stage exists to produce (design 5).  The user simulator is
built on it: a solver's question is matched to a `key` and the `answer` is returned
verbatim, which is why the answers are one fact each in the register of a colleague and
never a restatement of the specification.

The validation below is design 5 and 5.2 made enforceable at the point of construction,
so an entry that cannot claim to be load-bearing never reaches a file:

* a jargon entry carries its coined term as an alias, because the coined term is exactly
  what layer 1 of the dispatcher matches on;
* a contradiction has two sides and names which of them reconstructs the gold -- truth is
  `gold_plsql`, so the *injected* side is always the false one;
* every entry carries `restores`, because P4 reverts by it;
* every entry is `required`.  A perturbation the solver can route around is decoration,
  and decoration inflates the oracle without making the task harder.
"""

from __future__ import annotations

from dataclasses import dataclass, field

OPS = ("jargon", "commonsense", "reasoning", "mask", "contradiction",
       "env_contradiction")
PREFIX = {"jargon": "J", "commonsense": "S", "reasoning": "R", "mask": "M",
          "contradiction": "C", "env_contradiction": "E"}


class InvalidEntry(ValueError):
    """An oracle entry that breaks one of design 5's rules."""


@dataclass
class Entry:
    """One question the simulator can answer, and everything P4 needs to undo it."""

    id: str
    op: str                                  # one of OPS
    key: str                                 # the canonical question, in one clause
    answer: str                              # returned verbatim by the simulator
    aliases: list[str] = field(default_factory=list)
    anchor: dict = field(default_factory=dict)      # file/prompt, section, span, stage
    required: bool = True
    restores: dict = field(default_factory=dict)    # the exact original text
    retracted_claim: str | None = None
    sides: list[dict] = field(default_factory=list)   # contradictions only
    truthful_side: str = ""
    truthful_survives: bool = True                    # contradictions only; see ops/contradict
    term: str = ""                                    # jargon only
    kind: str = ""                                    # env_contradiction only ("schema")

    def validate(self) -> None:
        if self.op not in OPS:
            raise InvalidEntry(f"{self.id}: unknown op {self.op!r}")
        if not self.key.strip():
            raise InvalidEntry(f"{self.id}: an entry with no key cannot be asked for")
        if not self.answer.strip():
            raise InvalidEntry(f"{self.id}: an entry with no answer restores nothing")
        if not self.required:
            raise InvalidEntry(f"{self.id}: not load-bearing")
        if not self.restores.get("text") and self.op != "contradiction":
            raise InvalidEntry(f"{self.id}: no `restores.text`, so P4 cannot revert it")
        if self.op == "jargon":
            if not self.term:
                raise InvalidEntry(f"{self.id}: a jargon entry with no coined term")
            if self.term.lower() not in {alias.lower() for alias in self.aliases}:
                raise InvalidEntry(f"{self.id}: the coined term must be an alias")
        if self.op in ("contradiction", "env_contradiction"):
            if len(self.sides) != 2:
                raise InvalidEntry(f"{self.id}: a contradiction has exactly two sides, "
                                   f"got {len(self.sides)}")
            names = [side.get("where", "") for side in self.sides]
            if self.truthful_side not in names:
                raise InvalidEntry(f"{self.id}: truthful_side {self.truthful_side!r} "
                                   f"names neither side ({names})")
        if self.op == "env_contradiction" and not self.kind:
            raise InvalidEntry(f"{self.id}: an environment contradiction must name its "
                               f"kind (schema | data)")

    def as_record(self) -> dict:
        payload = {
            "id": self.id, "op": self.op, "key": self.key,
            "aliases": list(dict.fromkeys(self.aliases)),
            "answer": self.answer, "anchor": self.anchor,
            "required": self.required, "restores": self.restores,
            "retracted_claim": self.retracted_claim,
        }
        if self.op == "jargon":
            payload["term"] = self.term
        if self.op in ("contradiction", "env_contradiction"):
            payload["sides"] = self.sides
            payload["truthful_side"] = self.truthful_side
            payload["truthful_survives"] = self.truthful_survives
        if self.op == "env_contradiction":
            payload["kind"] = self.kind
        return payload


def number(entries: list[Entry]) -> list[Entry]:
    """`J1`, `M1`, `M2`, `C1` -- stable ids, assigned once the operator order is fixed."""
    seen: dict[str, int] = {}
    for entry in entries:
        seen[entry.op] = seen.get(entry.op, 0) + 1
        entry.id = f"{PREFIX[entry.op]}{seen[entry.op]}"
    return entries


def validate_all(entries: list[Entry], *, claims_declared: int = 0) -> None:
    for entry in entries:
        entry.validate()
    ids = [entry.id for entry in entries]
    if len(set(ids)) != len(ids):
        raise InvalidEntry(f"duplicate oracle ids: {ids}")
    retracted = sum(1 for entry in entries if entry.retracted_claim)
    if retracted > claims_declared:
        raise InvalidEntry(f"{retracted} claim(s) retracted but the profile declares "
                           f"{claims_declared}")


def from_record(payload: dict) -> Entry:
    """Read an emitted entry back, for `multi verify` and `multi tier`."""
    return Entry(
        id=payload["id"], op=payload["op"], key=payload["key"],
        answer=payload["answer"], aliases=list(payload.get("aliases") or []),
        anchor=payload.get("anchor") or {}, required=bool(payload.get("required", True)),
        restores=payload.get("restores") or {},
        retracted_claim=payload.get("retracted_claim"),
        sides=list(payload.get("sides") or []),
        truthful_side=payload.get("truthful_side", ""),
        truthful_survives=bool(payload.get("truthful_survives", True)),
        term=payload.get("term", ""),
        kind=payload.get("kind", ""))
