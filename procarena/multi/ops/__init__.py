"""The three operators, the fence they are threaded through, and what they return.

Every operator does the same four things (implementation 5.1): select `count` candidate
units the fence has not put out of reach, make one Pro/high call for all of them at once,
locate the replies back onto the spans it already knows, and check its own postconditions.
Only the prompt differs, and only by fragments the profile supplies.

The fence is design 2.5, as four predicates checked *at selection time* rather than
repaired afterwards.  Repair is where a perturbation stops being recorded.
"""

from __future__ import annotations

from dataclasses import dataclass, field

from ...common.config import Config
from ...common.edits import Edit
from ...common.journal import Journal
from ...common.llm import Client
from ..oracle import Entry
from ..units import Unit


@dataclass
class Ctx:
    """What every operator needs and none of them owns."""

    client: Client
    config: Config
    journal: Journal
    task: object                       # multi.singleturn.SingleTurnTask
    dialect_name: str = ""
    feedback: str = ""
    profile_register: str = ""     # set by the operator; read by the guessability gate


@dataclass
class Result:
    """What one operator produced, or why it could not."""

    edits: list[Edit] = field(default_factory=list)
    entries: list[Entry] = field(default_factory=list)
    status: str = ""                   # a design-9 status when it failed
    detail: str = ""

    @property
    def ok(self) -> bool:
        return not self.status

    @classmethod
    def drop(cls, status: str, detail: str = "") -> "Result":
        return cls(status=status, detail=detail)


@dataclass
class Fence:
    """The growing off-limits set of design 2.5."""

    terms: list[str] = field(default_factory=list)     # coined terms that must survive
    consumed: set[str] = field(default_factory=set)    # unit ids already perturbed
    by_op: dict = field(default_factory=dict)          # unit id -> the operator that took it
    masked: list[str] = field(default_factory=list)    # text a mask removed

    def free(self, units: list[Unit], surface_of, *,
             protect_terms: bool = False) -> list[Unit]:
        """The units an operator may still choose.

        `protect_terms` is masking's rule: removing the passage that uses a coined term
        makes the term unaskable and turns a recorded jargon injection into a silent,
        unrecorded mask.
        """
        out = []
        for unit in units:
            if unit.id in self.consumed:
                continue
            if protect_terms:
                body = unit.text(surface_of(unit.surface))
                if any(term.lower() in body.lower() for term in self.terms):
                    continue
            out.append(unit)
        return out

    def contradictable(self, units: list[Unit]) -> list[Unit]:
        """Design 2.5: C may not target a fact M removed -- there is nothing left to
        contradict.  A fact J renamed is still visible and still true, so it is a legal
        second choice, taken only when nothing untouched remains: contradicting a coined
        term makes the solver resolve two unknowns at once, which is what design 2.5 is
        avoiding, but it is better than having no contradiction at all in a three-step
        ticket.
        """
        untouched = [unit for unit in units if unit.id not in self.consumed]
        if untouched:
            return untouched
        return [unit for unit in units if self.by_op.get(unit.id) == "jargon"]

    def absorb(self, op: str, entries: list[Entry], used: list[Unit]) -> None:
        for unit in used:
            self.consumed.add(unit.id)
            self.by_op[unit.id] = op
        for entry in entries:
            if entry.op == "jargon" and entry.term:
                self.terms.append(entry.term)
            if entry.op == "mask":
                self.masked.append(entry.answer)

    def describe(self) -> str:
        if not self.terms:
            return "(no coined terms yet)"
        return ", ".join(f"{term!r}" for term in self.terms)


def registry() -> dict:
    """Imported lazily so `ops` stays importable from the profiles it is used by."""
    from . import commonsense, contradict, env_contradict, jargon, mask, reasoning
    return {"jargon": jargon.run, "commonsense": commonsense.run,
            "reasoning": reasoning.run, "mask": mask.run,
            "contradiction": contradict.run, "env_contradiction": env_contradict.run}
