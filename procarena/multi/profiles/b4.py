"""B4 -- Completion / Continuation. Prompt and TODO comment, code frozen.

B4 is the one scenario that ships a specification and a code comment describing the *same*
missing code, which single-turn made deliberate: the TODO is a vague landmark, the prompt
is the precise spec, and they are not duplicates.

**That pairing is the best contradiction site in the corpus.**  Spec versus comment is the
most common inconsistency in real code and B4 hands it over pre-built.  Neither artifact is
privileged, both were given to the solver, and the question -- "should the inner update run
on fixed visits or open ones?" -- is precisely the clarification a developer asks.  So the
contradiction runs in `replace` mode over the TODO comment itself, which is prose living
inside a frozen file: it is not part of the splice, and design 2.4 names it as the one
allowed exception.
"""

from __future__ import annotations

import re

from ...single.carve import Span
from .. import units as U
from ..surfaces import PROMPT, Surface
from . import Claim, Counts, Profile, SiteRules
from . import sites

CODE = "incomplete_procedure.sql"
_TODO = re.compile(r"--\s*TODO:.*?(?=\n)", re.S)


def extract(surface: Surface, task) -> list:
    """One stated requirement per unit -- a bullet where the prompt uses bullets, a
    paragraph where it uses prose.  B4 does both, task by task.

    `prose_units` rather than `spec_blocks` alone, and B4 needed it more than the four
    profiles that got it first: its prompt is the smallest surface in the corpus, and
    `pipeline.extract_units` then drops whatever overlaps the frozen signature or
    submission instruction.  Measured on the delivered corpus *after* that filter, blank
    lines alone left 32 of 120 tasks with a single perturbable unit and 7 with none, so
    the count rules starved and B4 shipped 1.3 oracle entries per task against the
    corpus mean of 4.5.  Falling back to sentences takes every task to three operators
    without moving a single threshold.
    """
    if surface.name != PROMPT:
        return []
    return U.prose_units(surface, kind="requirement")


def as_todo(text: str) -> str:
    """Put a rewritten comment back into the shape of a comment.

    One line, no `--` inside it, one `TODO:` at the front.  A comment that stops looking
    like one stops being findable and stops being a comment, and the site is located by
    exactly that shape.
    """
    body = " ".join(text.replace("--", " ").split())
    body = re.sub(r"^(?:TODO\s*:\s*)+", "", body, flags=re.I)
    return f"-- TODO: {body}"


def todo_spans(text: str) -> list[Span]:
    """The only region of the frozen file an edit may touch."""
    match = _TODO.search(text)
    return [Span(*match.span(), "editable")] if match else []


def _population(all_units, task) -> int:
    return U.count(all_units, "requirement") or 1


def splice_intact(task, before: dict, after: dict, entries) -> str:
    """`splice(incomplete, removed_code) == gold`, re-run on the code as shipped.

    The statement this makes is that the comment perturbation stayed outside the code.
    The hole is located by the TODO comment *as it now reads* rather than by the marker
    single-turn stored, because rewriting that comment is the whole of what B4's
    contradiction does -- design 2.4 names it as the one prose exception inside a frozen
    file.  What must not move is a single character of code around it.
    """
    from ...single.carve import normalize

    removed = (task.hidden or {}).get("removed_code")
    text = after.get(CODE)
    if not removed or text is None:
        return ""
    match = _TODO.search(text)
    if not match:
        return "the TODO comment is no longer in the incomplete procedure"
    spliced = text[:match.start()] + removed + text[match.end() + 1:]
    if normalize(spliced) != normalize(task.gold_plsql):
        return "the incomplete procedure no longer splices back to the gold"
    return ""


PROFILE = Profile(
    scenario="b4",
    surfaces=(PROMPT, CODE),
    frozen=(),
    register="specification of a block of missing code",
    extract=extract,
    counts=Counts(
        jargon=lambda units: 1 if U.count(units, "requirement") >= 3 else 0,
        # B4 has the smallest surface of the nine, so masking has to leave the
        # contradiction a stated requirement to disagree with.
        mask=lambda units: 1 if U.count(units, "requirement") >= 2 else 0,
        contradiction=lambda units: 1,
        population=_population),
    jargon_kinds=("requirement",),
    mask_kinds=("requirement",),
    contradiction_kinds=("requirement",),
    jargon_surface=PROMPT,
    mask_surface=PROMPT,
    contradiction_surface=PROMPT,
    editable={CODE: todo_spans},
    sites=SiteRules(
        surface=CODE, mode="replace", wrap=lambda text: as_todo(text),
        label="the TODO comment",
        place="the `-- TODO:` comment in the incomplete procedure, which a developer left "
              "as a landmark for the missing block",
        locate=sites.span_matching(CODE, r"--\s*TODO:.*?(?=\n)")),
    claims=(Claim(surface=PROMPT,
                  pattern=r"\ball (?:two|three|four|five) of the following\b",
                  replacement="all of the following", scope="match"),),
    checks=(splice_intact,),
    notes="\n- A TODO comment is a landmark, not a specification: it gestures at "
          "relationships in the loose register a developer writes for themselves, on one "
          "line, with no exact literals and no code.",
)
