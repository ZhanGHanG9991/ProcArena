"""The three things every recipe deals in: a material file, a subtraction contract, a result.

Kept apart from the recipes so `pipeline.py` can run all nine without importing any of
them, and so a new sub-scenario is one module rather than an edit to the pipeline.
"""

from __future__ import annotations

from dataclasses import dataclass, field


@dataclass(frozen=True)
class Material:
    """One file the solver receives alongside the prompt."""

    file: str          # the name it is written under, next to task.json
    kind: str          # what it is, for the record and for the prompt writer
    text: str

    def as_record(self) -> dict:
        return {"file": self.file, "kind": self.kind}


@dataclass(frozen=True)
class Contract:
    """The subtraction contract of design 4, as the prompt writer is handed it."""

    register: str      # what kind of document the prompt should read as
    keeps: str         # what stays in the prompt
    drops: str         # what the materials now carry, and the prompt must not repeat
    notes: str = ""    # anything else true of this sub-scenario only

    # Whether a database spelling in the prompt is a *rejection* or merely a number in the
    # report.  On for the scenarios whose request is meant to read as business intent; off
    # for A5 and B4, whose contracts legitimately keep operational detail -- A5 must say
    # which component runs with which arguments, and B4's prompt is where the hole's
    # specification belongs (design 4).  The measurement is taken either way.
    enforce_vocabulary: bool = True


@dataclass
class Built:
    """What T1 + T2 produced for one base task."""

    ok: bool = True
    status: str = ""                 # the design-8 status, when not ok
    detail: str = ""
    materials: list[Material] = field(default_factory=list)
    identity: dict = field(default_factory=dict)   # what T2 checked, and that it passed
    hidden: dict = field(default_factory=dict)     # answer keys the solver never sees
    grading: dict = field(default_factory=lambda: {"submission": "procedure",
                                                   "checks": ["ex"]})
    facts: dict = field(default_factory=dict)      # extra context for the prompt writer

    @classmethod
    def drop(cls, status: str, detail: str = "") -> "Built":
        return cls(ok=False, status=status, detail=detail)


def block(materials: list[Material]) -> str:
    """The materials as the prompt writer sees them: whole files, in order, labelled."""
    parts = []
    for material in materials:
        parts.append(f"--- FILE: {material.file}  ({material.kind}) ---\n{material.text}")
    return "\n\n".join(parts) if parts else "(this sub-scenario has no material files)"
