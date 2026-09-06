"""An addressable text with regions a perturbation may not touch.

Design 3 makes the point this module exists to implement: perturbing a prompt is not
*harder* than perturbing a file, it is *less free*.  A material file is editable end to
end; a prompt is segmented once, at load, into an editable region and the frozen spans of
design 2.4 -- the signature and the submission-format instruction.  Everything downstream
sees a `Surface` and never asks which kind it is, which is what keeps A5 and B4, whose
spec-carrier is the prompt, from needing a code path of their own.

Segmentation does not guess.  The signature is found as a balanced `sp(...)` parameter
list, which is the same thing `common/plsql.signature` reads out of the gold; the
submission instruction is found as the line that states what to return.  A prompt in which
either cannot be located drops at P0 with `prompt_not_segmentable` rather than being
perturbed hopefully -- an edit that lands on a signature is a task the call suite can no
longer grade.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field

from ..common.edits import Edit
from ..single.carve import Span

PROMPT = "prompt"


class NotSegmentable(ValueError):
    """A prompt whose frozen spans could not all be located."""


@dataclass
class Surface:
    """One text a perturbation may be applied to."""

    name: str                                  # a filename, or "prompt"
    text: str
    kind: str                                  # "design document", "prompt", ...
    editable: tuple[Span, ...] = ()            # regions an edit may touch
    frozen: tuple[Span, ...] = ()              # the complement, for the record
    perturbed: bool = False
    refresh: object = None                     # text -> [Span]; how to re-find `editable`

    def accepts(self, edit: Edit) -> bool:
        """An edit is acceptable when one editable region wholly contains it."""
        return any(span.start <= edit.start and edit.end <= span.end
                   for span in self.editable)

    def rejects(self, items: list[Edit]) -> list[Edit]:
        return [item for item in items if not self.accepts(item)]

    def slice(self, span: Span) -> str:
        return self.text[span.start:span.end]

    def with_text(self, text: str) -> "Surface":
        """The same surface after an operator ran, re-segmented against the new text.

        Re-segmentation rather than span arithmetic: the frozen regions are found by what
        they *are*, so finding them again in the perturbed text is both simpler and a
        second check that the operator did not damage one.
        """
        if self.name == PROMPT:
            return segment_prompt(text, self.kind)
        if self.refresh is not None:
            spans = self.refresh(text)
            if not spans:
                raise NotSegmentable(
                    f"{self.name}: the editable region could not be found again after "
                    f"an operator ran")
            return Surface(name=self.name, text=text, kind=self.kind,
                           editable=tuple(spans),
                           frozen=tuple(_editable_from(list(spans), len(text))),
                           perturbed=True, refresh=self.refresh)
        return whole(self.name, text, self.kind, perturbed=True)


def whole(name: str, text: str, kind: str, *, perturbed: bool = False) -> Surface:
    """A material file: editable end to end."""
    return Surface(name=name, text=text, kind=kind,
                   editable=(Span(0, len(text), "editable"),), frozen=(),
                   perturbed=perturbed)


# --- prompt segmentation --------------------------------------------------------------

# `sp(` opens the parameter list in every prompt the single-turn stage writes, whether it
# is spelled bare, after CREATE OR REPLACE PROCEDURE, or inside backticks.
_PROC_CALL = re.compile(r"\bsp\s*\(", re.I)
# The sentence that states the output format.  `single/grading.instruction` supplies the
# words but the prompt writer places them, so what is matched is the *sentence* -- `[^.\n]`
# keeps a match inside one -- and it must be the imperative one.  Without that last
# condition "The procedure returns no result set" freezes a line of specification, which
# is a fact this stage is entitled to perturb.
_SUBMISSION = re.compile(
    r"[^.\n]*\breturn\b[^.\n]*?"
    r"(?:\bnothing else\b|\bno extra explanation\b|\bonly\b)[^.\n]*\.?", re.I)


def _balanced(text: str, open_at: int) -> int | None:
    depth = 0
    for index in range(open_at, len(text)):
        if text[index] == "(":
            depth += 1
        elif text[index] == ")":
            depth -= 1
            if depth == 0:
                return index + 1
    return None


def signature_spans(text: str) -> list[Span]:
    """Every `sp(...)` parameter list in the text, whole."""
    out = []
    for match in _PROC_CALL.finditer(text):
        close = _balanced(text, match.end() - 1)
        if close is None:
            continue
        out.append(Span(match.start(), close, "signature"))
    return out


def submission_spans(text: str) -> list[Span]:
    return [Span(*match.span(), "submission") for match in _SUBMISSION.finditer(text)]


def _editable_from(frozen: list[Span], length: int) -> tuple[Span, ...]:
    ordered = sorted(frozen, key=lambda span: span.start)
    merged: list[Span] = []
    for span in ordered:
        if merged and span.start <= merged[-1].end:
            merged[-1] = Span(merged[-1].start, max(merged[-1].end, span.end),
                              merged[-1].kind)
        else:
            merged.append(span)

    editable, cursor = [], 0
    for span in merged:
        if span.start > cursor:
            editable.append(Span(cursor, span.start, "editable"))
        cursor = span.end
    if cursor < length:
        editable.append(Span(cursor, length, "editable"))
    return tuple(editable)


def segment_prompt(text: str, kind: str = PROMPT) -> Surface:
    """The prompt, with its signature and submission instruction frozen (design 2.4)."""
    signatures = signature_spans(text)
    submissions = submission_spans(text)
    if not signatures:
        raise NotSegmentable("no sp(...) parameter list found in the prompt")
    if not submissions:
        raise NotSegmentable("no submission-format instruction found in the prompt")
    frozen = signatures + submissions
    return Surface(name=PROMPT, text=text, kind=kind,
                   editable=_editable_from(frozen, len(text)),
                   frozen=tuple(sorted(frozen, key=lambda span: span.start)))


# --- a task's surfaces ----------------------------------------------------------------

@dataclass
class Loaded:
    """The surfaces one task offers, keyed by name."""

    by_name: dict[str, Surface] = field(default_factory=dict)

    def __getitem__(self, name: str) -> Surface:
        return self.by_name[name]

    def __contains__(self, name: str) -> bool:
        return name in self.by_name

    def values(self):
        return self.by_name.values()

    def replace(self, surface: Surface) -> "Loaded":
        return Loaded({**self.by_name, surface.name: surface})
