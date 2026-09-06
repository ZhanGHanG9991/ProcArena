"""A sub-scenario, as data.

Implementation 1: single-turn factors by sub-scenario because its nine recipes share
nothing; multi-turn factors by operator because its nine sub-scenarios do the same three
things to different texts.  So there are three operators in `ops/` and nine profiles here,
and a profile is a dataclass -- which file, what counts as one fact, how many, where the
second place is -- plus the handful of small functions where data is not expressive
enough.

`override` is the pressure valve, and it has exactly **five** entries across the eleven
profiles (A3's mask and contradiction, C1's mask, C2's mask, and B2's mask).  Those five
are also exactly the zero-model-call cells of the design's cost table: the override
mechanism and the cost saving are the same fact.  The fifth was the design conversation
the implementation document asked for: B2's specification is code, like C2's, so it takes
C2's shape -- the same elision, from `profiles/elision.py` -- rather than a sixth kind of
mask.  A sixth entry is a design conversation again.
"""

from __future__ import annotations

from collections.abc import Callable
import inspect
from dataclasses import dataclass, field

from ..surfaces import Surface

# Nothing is reserved any more: a1 and b2 gained records and profiles.  Kept as a name
# so the stage's vocabulary does not change.
RESERVED: tuple[str, ...] = ()


@dataclass(frozen=True)
class Claim:
    """A completeness claim that masking falsifies, and what it becomes (design 2.3).

    `pattern` locates the claim by the phrase that makes it -- "exhaustive", "every slot"
    -- rather than by trying to describe a whole sentence in a regex.  T3 writes these
    sentences and is free to word them, and a sentence regex is exactly the wrong tool for
    prose it did not write: `[^.]*` stops at the full stop in "examples.md" and takes the
    retraction with it.  `scope` then says how much comes out, and a *sentence* is found by
    walking out to its boundaries in code, where "a full stop followed by a capital" can be
    told apart from "a full stop inside a filename".

    A pattern that matches more than once is refused rather than guessed at: retracting the
    wrong sentence is exactly the unrecorded lie the rule exists to prevent.
    """

    surface: str          # usually "prompt"
    pattern: str          # a regex locating the phrase that makes the claim
    replacement: str = ""  # what replaces the removed span (re.sub syntax on the match)
    scope: str = "sentence"  # sentence | match


@dataclass(frozen=True)
class SiteRules:
    """Where a contradiction's second, false statement goes.

    Two modes, because the corpus offers two shapes of second place.  `insert` puts a new
    statement at a position -- a summary line, the end of a section -- and reverts by
    construction, since a zero-width edit deletes what it inserted.  `replace` rewrites a
    passage that already exists, which is what B4's `-- TODO:` comment and C1's constant
    descriptions want: the contradiction is between two things that were *both* already
    there, and only one of them moves.
    """

    surface: str
    place: str                                  # prose, for the operator's prompt
    locate: Callable                            # (surfaces, units, unit) -> int | Span
    mode: str = "insert"                        # insert | replace
    label: str = ""                             # short name for the oracle's `sides`
    # A heading the inserted statement opens with, for a surface that is divided into
    # sections.  Typography is not enough there: a paragraph appended after the last
    # `### {SLOT_8}` heading *belongs to SLOT_8*, however many blank lines precede it, so
    # a "closing note" placed that way silently rewrites the last section's requirement --
    # an unrecorded second contradiction, which design 2.3 forbids, and one the oracle's
    # `sides` then mis-anchors as a note that does not exist.  Opening a heading of its own
    # makes the closing note a closing note.  It reverts with the rest of the insertion.
    heading: str = ""
    # `replace` only: how the rewritten passage is put back into the shape of the one it
    # replaced.  B4's site is a code comment, and a comment that stops looking like one
    # stops being findable -- and stops being a comment.
    wrap: Callable | None = None

    def render(self, statement: str, surface: Surface, position: int) -> str:
        """The statement, punctuated so that it is its own paragraph.

        Both sides matter.  `slots.md` ends without a trailing newline, so an insertion at
        the end of the file that only punctuated its *tail* ran straight on from the last
        slot's description -- one sentence, two authors.  What precedes the site is as
        much part of placing a statement as what follows it.
        """
        if self.mode == "replace":
            statement = statement.strip()
            return self.wrap(statement) if self.wrap else statement
        head = surface.text[:position]
        before = "" if not head or head.endswith("\n\n") else (
            "\n" if head.endswith("\n") else "\n\n")
        tail = surface.text[position:position + 1]
        after = "" if tail == "" else ("\n" if tail == "\n" else "\n\n")
        statement = statement.strip()
        # The operator's prompt names the heading, so the model sometimes writes it too.
        # Prepending a second one is the same defect in miniature: a heading that is not
        # a heading of anything.
        if self.heading and statement.startswith(self.heading):
            return before + statement + after
        body = f"{self.heading}\n\n{statement}" if self.heading else statement
        return before + body + after


def _count(rule, units: list, task) -> int:
    """Call a count rule, passing the task only to the rules that ask for it.

    A count is almost always a property of the surface alone, and every rule was written
    that way.  A2 is the exception and it is not an arbitrary one: its mask is proved
    load-bearing by an element of the coverage inventory going missing from the document
    (`profiles/a2.coverage_inverted`), and whether that is *achievable* depends on where
    this document happens to repeat itself -- which is a fact about the task, not about
    how many units the surface has.
    """
    # By arity, not by catching TypeError: a rule that raises TypeError inside itself
    # would otherwise be silently retried with the wrong signature and the bug hidden.
    wants_task = len(inspect.signature(rule).parameters) >= 2
    return int(rule(units, task) if wants_task else rule(units))


@dataclass(frozen=True)
class Counts:
    """x, y and z as rules over the units (design 10.1), not as flat integers.

    Flat integers are the wrong shape because the surfaces are not a flat size: measured
    over `st01` the same sub-scenario varies by three times or more in how many facts its
    surface holds, so a fixed `y = 2` is a quarter of one A4 task and two-fifths of
    another.
    """

    # `(units)` or `(units, task)` -- see `_count`.  Most rules only need to count what
    # the surface holds; A2's mask also has to ask whether this particular document's
    # coverage inventory can be inverted at all.
    jargon: Callable
    mask: Callable
    contradiction: Callable = lambda units: 1
    population: Callable[[list, object], int] | None = None

    def resolve(self, units: list, config, task) -> tuple[dict, str]:
        """The profile's rule, then the override, then the budget rule -- in one place.

        The budget rule guards *overrides*, not the profile's own defaults.  The defaults
        were derived per scenario from what its surface actually holds (design 10.1) and
        several are deliberately a large share of a small surface -- B3 masks two of its
        three reported facts on purpose.  What must not happen is `--mask 12` quietly
        turning a specification into a different, emptier task.
        """
        resolved = {"jargon": _count(self.jargon, units, task),
                    "mask": _count(self.mask, units, task),
                    "contradiction": _count(self.contradiction, units, task)}
        overridden = {}
        for name, knob in (("jargon", config.jargon), ("mask", config.mask),
                           ("contradiction", config.contradict)):
            if knob is not None:
                resolved[name] = int(knob)
                overridden[name] = int(knob)
        for name in resolved:
            resolved[name] = max(0, resolved[name])
        if not overridden:
            return resolved, ""

        total = sum(resolved.values())
        size = self.population(units, task) if self.population else len(units)
        if size and total > config.max_perturbation_share * size:
            return resolved, (
                f"the requested {total} perturbation(s) are more than "
                f"{config.max_perturbation_share:.0%} of the surface's {size} unit(s); "
                f"a surface perturbed past that point is a different, emptier task")
        return resolved, ""


def _default_site(name: str = "prompt") -> SiteRules:
    return SiteRules(surface=name, place="the end of the document",
                     locate=lambda surfaces, units: len(surfaces[name].text))


@dataclass(frozen=True)
class Profile:
    """One sub-scenario's description of its own surface."""

    scenario: str
    surfaces: tuple[str, ...]          # spec-carriers (design 3); "prompt" is a legal name
    frozen: tuple[str, ...]            # artifacts P4 asserts are byte-identical
    register: str                      # "design document", "maintenance ticket", ...
    extract: Callable[[Surface, object], list]
    counts: Counts
    sites: SiteRules
    jargon_kinds: tuple[str, ...] = ()
    mask_kinds: tuple[str, ...] = ()
    contradiction_kinds: tuple[str, ...] = ()
    jargon_surface: str = ""           # defaults to surfaces[0]
    mask_surface: str = ""             # a single surface, or use `mask_surfaces`
    mask_surfaces: tuple[str, ...] = ()  # B3 withholds facts from two files at once
    contradiction_surface: str = ""
    rename_references: bool = False    # A2: rename a rule's references to the coined term
    shared_term: bool = False          # A4: one coined semantic spanning several passages
    jargon_sites: Callable | None = None   # how many passages one shared term covers
    editable: dict = field(default_factory=dict)   # surface -> text -> [Span] it may touch
    claims: tuple[Claim, ...] = ()
    # Which passages masking should reach for first.  The default asks "does this passage
    # state something the document states nowhere else?"; A2 can do better, because
    # single-turn already computed the exact inventory of facts the gold needs.
    mask_preference: Callable | None = None
    # How a mask takes information away.  "detail" removes one fact from inside a passage
    # and leaves the passage; "whole" removes the passage outright, which is what design 6
    # asks for where a passage *is* one atomic thing -- a slot entry, a reported fact.
    mask_mode: str = "detail"
    override: dict = field(default_factory=dict)
    checks: tuple[Callable, ...] = ()
    notes: str = ""                    # extra guidance appended to the operator prompts
    # Which knowledge kinds may claim a share of the jargon budget.  The split itself is
    # sampled per task (pipeline.sample_knowledge); this field only narrows the menu --
    # A4 keeps jargon alone because its shared-term machinery is jargon-specific.
    knowledge_kinds: tuple[str, ...] = ("jargon", "commonsense", "reasoning")
    # Whether the environment-schema contradiction kind may be drawn for this scenario.
    # Off where the profile overrides the contradiction operator (A3): the override is
    # the scenario's own idea of a contradiction, and E would bypass it.
    env_contradiction: bool = True


def profile(scenario: str, variant: str = "", dialect: str = ""):
    from . import a1, a2, a3, a4, a5, b1, b2, b3, b4, c1, c2

    table = {"a1": a1, "a2": a2, "a3": a3, "a4": a4, "a5": a5, "b1": b1, "b2": b2,
             "b3": b3, "b4": b4, "c1": c1, "c2": c2}
    if scenario in RESERVED:
        raise KeyError(f"{scenario} is reserved and has no multi-turn profile yet")
    try:
        module = table[scenario]
    except KeyError:
        raise KeyError(f"no multi-turn profile for scenario {scenario!r}") from None
    # A profile whose surface name depends on the dialect asks for it -- C2's material is
    # named after its *source* dialect, which is the other one.
    by_dialect = getattr(module, "for_dialect", None)
    if by_dialect and dialect:
        return by_dialect(dialect)
    chooser = getattr(module, "for_variant", None)
    return chooser(variant) if chooser else module.PROFILE
