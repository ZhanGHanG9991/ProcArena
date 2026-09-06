"""B3's submission format: a structured diff against the buggy procedure, and its applier.

Design 5 says why the format exists rather than what it looks like: B3 keeps the whole
well-rounded prompt, so a whole-procedure submission would let a solver ignore the buggy
code and write the answer from the specification -- and B3 would be A1 with a distracting
attachment.  Making the submission a diff forces the defects to be *located*.

Two decisions here follow from that, and both are strict on purpose:

* an edit carries the exact text it replaces, and the applier checks it.  The anchor is
  quoted from a file the solver was handed, so matching it is part of the task, not an
  accident of formatting.
* an unappliable or overlapping diff is a *failed submission*, not a repair job.  There
  is no fuzzy matching, because a fuzzy match would silently grade a different edit than
  the one the solver wrote.
"""

from __future__ import annotations

import difflib
from dataclasses import dataclass

MAX_EDITS = 64

# An `old` may not span more than this.  The format exists to force the defect to be
# *located* (see the module docstring), and a whole-file `old` is the way around that:
# measured over b3, 46 of 120 pilot submissions replaced the entire procedure in one
# edit, so it never had to find anything.  The reference diffs -- what `make` produces
# from gold -- span at most 5 lines, so 8 refuses the escape hatch without touching any
# legitimately-shaped edit.
MAX_OLD_LINES = 8


@dataclass
class Applied:
    ok: bool
    text: str = ""
    error: str = ""


def _lines(text: str) -> list[str]:
    return text.replace("\r\n", "\n").replace("\r", "\n").split("\n")


def apply(buggy: str, payload: dict) -> Applied:
    """Apply a structured diff to `buggy`, or explain exactly why it does not apply."""
    if not isinstance(payload, dict):
        return Applied(False, error="submission is not a JSON object")
    edits = payload.get("edits")
    if not isinstance(edits, list) or not edits:
        return Applied(False, error="submission has no `edits` list")
    if len(edits) > MAX_EDITS:
        return Applied(False, error=f"submission has {len(edits)} edits, "
                                    f"more than the {MAX_EDITS} allowed")

    lines = _lines(buggy)
    normalised = []
    for position, edit in enumerate(edits, 1):
        if not isinstance(edit, dict):
            return Applied(False, error=f"edit {position} is not an object")
        try:
            line = int(edit.get("line"))
        except (TypeError, ValueError):
            return Applied(False, error=f"edit {position} has no integer `line`")
        old = edit.get("old", "")
        new = edit.get("new", "")
        if not isinstance(old, str) or not isinstance(new, str):
            return Applied(False, error=f"edit {position}: `old` and `new` must be strings")
        if line < 1 or line > len(lines) + 1:
            return Applied(False, error=f"edit {position}: line {line} is outside the "
                                        f"file's 1..{len(lines)}")
        old_lines = _lines(old) if old else []
        if len(old_lines) > MAX_OLD_LINES:
            return Applied(False, error=f"edit {position}: `old` spans "
                                        f"{len(old_lines)} lines, over the "
                                        f"{MAX_OLD_LINES}-line limit. Anchor the edit on "
                                        f"the lines you are actually changing.")
        start = line - 1
        stop = start + len(old_lines)
        if stop > len(lines):
            return Applied(False, error=f"edit {position}: `old` runs past the end of "
                                        f"the file")
        if old_lines and lines[start:stop] != old_lines:
            found = "\n".join(lines[start:stop])
            return Applied(False, error=f"edit {position}: `old` does not match line "
                                        f"{line}. expected {old!r}, file has {found!r}")
        normalised.append((start, stop, _lines(new) if new else []))

    for index, (start, stop, _) in enumerate(normalised):
        for other_start, other_stop, _ in normalised[index + 1:]:
            # A pure insertion is a zero-width span; two of them at the same point are
            # ambiguous, and a span overlapping another is ambiguous outright.
            if start < other_stop and other_start < stop:
                return Applied(False, error="edits overlap")
            if start == other_start and (start == stop or other_start == other_stop):
                return Applied(False, error="two edits anchored at the same line")

    out = list(lines)
    for start, stop, replacement in sorted(normalised, key=lambda item: -item[0]):
        out[start:stop] = replacement
    return Applied(True, "\n".join(out))


def make(buggy: str, fixed: str) -> dict:
    """The diff that turns `buggy` into `fixed`, in the submission format.

    Built at construction time and kept as the task's hidden reference: it is what
    `verify` submits to prove the criterion is satisfiable, the same way base-task verify
    replays the gold against itself.
    """
    before, after = _lines(buggy), _lines(fixed)
    edits = []
    matcher = difflib.SequenceMatcher(None, before, after, autojunk=False)
    for tag, i1, i2, j1, j2 in matcher.get_opcodes():
        if tag == "equal":
            continue
        edits.append({
            "line": i1 + 1,
            "old": "\n".join(before[i1:i2]),
            "new": "\n".join(after[j1:j2]),
        })
    return {"edits": edits}
