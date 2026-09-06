"""One fact, addressably -- and the handful of extractors that find them.

The reason there is no Markdown parser and no NLP here is that **we generated these
surfaces ourselves**.  `slots.md` has `### {SLOT_k}` headings because `recipes/a4.py`
emitted them; `constants.md` has one `- ` line per constant because `recipes/c1.py`
emitted them; `examples.md` has `## Example k` sections because `recipes/a3.py` emitted
them.  Extraction is therefore *recall*, not parsing, and an extractor is a few lines of
regex over a layout the repository controls.

The standing rule that keeps it that way (implementation 4.4): when a perturbation wants
structure the single-turn prompts do not mandate, **tighten the prompt** -- do not add
tolerance here.  Tolerance is where a layout assumption goes to hide, and a tolerant
extractor that silently finds nothing drops a record at P0 for the wrong reason.

The rule has a second half, and `prose_units` at the bottom of this file is where it
lives: when the single-turn prompt mandates the *absence* of a layout -- as
`T1_B1_CHANGE` does with "continuous prose, not a numbered list", and as the T2/T4
registers do to A1's, A3's and A5's prompts -- then reading the text as prose is not
tolerance, it is the only honest read.  What is forbidden is guessing at a structure
nobody promised; blank lines and sentence boundaries promise nothing.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field

from ..single.carve import Span, regions
from .surfaces import Surface


@dataclass(frozen=True)
class Unit:
    """One fact a single perturbation consumes."""

    id: str            # "rule:Para height deletion condition", "slot:SLOT_5"
    surface: str
    span: Span
    kind: str          # "rule" | "example" | "slot" | "step" | "constant" | ...
    label: str         # human-readable; becomes the oracle key and the model's handle
    payload: dict = field(default_factory=dict)

    def text(self, surface: Surface) -> str:
        return surface.text[self.span.start:self.span.end]


def count(units: list[Unit], *kinds: str) -> int:
    return sum(1 for unit in units if not kinds or unit.kind in kinds)


def of_kind(units: list[Unit], *kinds: str) -> list[Unit]:
    return [unit for unit in units if unit.kind in kinds]


def _trimmed(text: str, start: int, end: int) -> tuple[int, int]:
    """Drop trailing blank space from a block, so a deletion leaves no ragged hole."""
    while end > start and text[end - 1] in " \t\n":
        end -= 1
    return start, end


# --- generic extractors ---------------------------------------------------------------

def blocks(surface: Surface, pattern: re.Pattern, kind: str, *,
           label_group: int | str = 1, within: Span | None = None) -> list[Unit]:
    """Heading-delimited sections: each match runs to the start of the next match.

    Used for `## Example 4` (A3), `### {SLOT_5}` (A4) and `## 4. Rule catalogue` (A2).
    """
    text = surface.text
    lower, upper = (within.start, within.end) if within else (0, len(text))
    found = [match for match in pattern.finditer(text)
             if lower <= match.start() < upper]
    units = []
    for index, match in enumerate(found):
        stop = found[index + 1].start() if index + 1 < len(found) else upper
        start, stop = _trimmed(text, match.start(), stop)
        label = match.group(label_group).strip()
        units.append(Unit(f"{kind}:{label}", surface.name, Span(start, stop, kind),
                          kind, label, {"heading": match.group(0).strip()}))
    return units


_TABLE_ROW = re.compile(r"^\|\s*\*\*(?P<name>[^*|]+)\*\*\s*\|(?P<body>[^\n]*?)\|\s*$",
                        re.M)


def table_rows(surface: Surface, kind: str = "rule", *,
               within: Span | None = None) -> list[Unit]:
    """`| **Name** | Definition |` rows -- the shape `T1_A2` mandates for section 4.

    The unit is the row's *content*, and deliberately stops before the line break.  A span
    that swallowed the newline would let a replacement that does not end in one join the
    row to whatever follows it -- which, for the last row of section 4, is the heading of
    section 5.  Deleting a row outright still leaves a clean table, because the mask
    operator swallows the blank line an empty replacement leaves behind.
    """
    text = surface.text
    lower, upper = (within.start, within.end) if within else (0, len(text))
    units = []
    for match in _TABLE_ROW.finditer(text):
        if not lower <= match.start() < upper:
            continue
        name = match.group("name").strip()
        units.append(Unit(f"{kind}:{name}", surface.name,
                          Span(match.start(), match.end(), kind), kind, name,
                          {"definition": match.group("body").strip()}))
    return units


_LIST_ITEM = re.compile(r"^(?P<indent>[ \t]*)(?P<marker>[-*•]|\d+[.)]|[a-z][.)])\s+"
                        r"(?P<body>\S[^\n]*)$", re.M)


def instruction_units(surface: Surface, *, top_only: bool = False,
                      kind: str = "step", within: Span | None = None) -> list[Unit]:
    """Every list item, as a disjoint span running to the next item at any level.

    A parent whose sub-items follow it therefore contributes only its own line: the
    parent states the condition, each child states one effect, and each is separately
    maskable.  That is what the design counts as an "instruction unit".
    """
    text = surface.text
    lower, upper = (within.start, within.end) if within else (0, len(text))
    found = [match for match in _LIST_ITEM.finditer(text)
             if lower <= match.start() < upper]
    if top_only:
        found = [match for match in found
                 if not match.group("indent") and re.fullmatch(r"\d+[.)]",
                                                               match.group("marker"))]
    units = []
    for index, match in enumerate(found):
        stop = found[index + 1].start() if index + 1 < len(found) else upper
        start, stop = _trimmed(text, match.start(), stop)
        label = match.group("marker") + " " + match.group("body")[:70].strip()
        units.append(Unit(f"{kind}:{index + 1}", surface.name, Span(start, stop, kind),
                          kind, label,
                          {"marker": match.group("marker"),
                           "depth": len(match.group("indent"))}))
    return units


def list_items(surface: Surface, pattern: re.Pattern, kind: str) -> list[Unit]:
    """One named entry per line, for the dictionaries the builder writes itself."""
    units = []
    for match in pattern.finditer(surface.text):
        name = match.group("name").strip()
        units.append(Unit(f"{kind}:{name}", surface.name,
                          Span(match.start(), match.end(), kind), kind, name,
                          {key: (value or "").strip()
                           for key, value in match.groupdict().items()}))
    return units


def code_regions(surface: Surface, *, min_statements: int = 1,
                 max_share: float = 0.6) -> list[Unit]:
    """`carve.regions` unchanged -- the same function, under the same size gate, that
    B4 uses to choose its hole.  C2's elided region is chosen this way (design 6.9).

    `regions` deliberately offers every nesting level, because B4 picks the level with the
    most siblings.  A *unit* may not nest inside another unit -- two overlapping units are
    two overlapping edits, and those have no well-defined inverse -- so the innermost
    non-overlapping set is taken here: smallest first, greedily, which leaves leaf
    branches rather than the whole body.
    """
    sql = surface.text
    offered = []
    for span in regions(sql):
        body = sql[span.start:span.end]
        if body.count(";") < min_statements or not body.strip():
            continue
        if (span.end - span.start) > max_share * len(sql):
            continue
        offered.append(span)

    taken: list[Span] = []
    for span in sorted(offered, key=lambda item: (item.end - item.start,
                                                  item.start)):
        if any(span.start < other.end and other.start < span.end for other in taken):
            continue
        taken.append(span)

    units = []
    for index, span in enumerate(sorted(taken, key=lambda item: item.start)):
        body = sql[span.start:span.end]
        units.append(Unit(f"region:{index}", surface.name,
                          Span(span.start, span.end, "region"), "region",
                          f"lines {sql[:span.start].count(chr(10)) + 1}"
                          f"-{sql[:span.end].count(chr(10)) + 1}",
                          {"statements": body.count(";")}))
    return units


_BLANK = re.compile(r"\n[ \t]*\n")


def spec_blocks(surface: Surface, *, kind: str = "requirement",
                within: Span | None = None) -> list[Unit]:
    """Blank-line blocks, with a block's list items broken out as units of their own.

    B4 states the specification of its hole as bullets in one task and as prose paragraphs
    in the next, and both are the same thing: one stated requirement.  Splitting on blank
    lines is a property of text rather than of a layout a model chose, so this stays
    within the standing rule -- it is not tolerance for an unmandated structure, it is the
    absence of any structural assumption at all.
    """
    text = surface.text
    lower, upper = (within.start, within.end) if within else (0, len(text))
    cuts = [lower] + [match.end() for match in _BLANK.finditer(text)
                      if lower <= match.start() < upper] + [upper]
    units: list[Unit] = []
    for index in range(len(cuts) - 1):
        start, stop = _trimmed(text, cuts[index], cuts[index + 1])
        if not text[start:stop].strip():
            continue
        block = Span(start, stop, kind)
        items = instruction_units(surface, kind=kind, within=block)
        if items:
            lead_start, lead_stop = _trimmed(text, start, items[0].span.start)
            if text[lead_start:lead_stop].strip():
                units.append(_unit(surface, lead_start, lead_stop, kind, len(units)))
            units += items
        else:
            units.append(_unit(surface, start, stop, kind, len(units)))
    return [Unit(f"{kind}:{index + 1}", unit.surface, unit.span, unit.kind, unit.label,
                 unit.payload)
            for index, unit in enumerate(sorted(units, key=lambda u: u.span.start))]


def _unit(surface: Surface, start: int, stop: int, kind: str, index: int) -> Unit:
    body = " ".join(surface.text[start:stop].split())
    return Unit(f"{kind}:{index + 1}", surface.name, Span(start, stop, kind), kind,
                body[:70], {})


def in_section(units: list[Unit], span: Span) -> list[Unit]:
    return [unit for unit in units
            if span.start <= unit.span.start and unit.span.end <= span.end]


_SENTENCE_END = re.compile(r"(?<=[.!?])[ \t]+(?=[A-Z\"'`(])")


def sentences(surface: Surface, *, kind: str = "requirement",
              within: Span | None = None) -> list[Unit]:
    """One sentence per unit, for prose that offers no other structure.

    A well-rounded prompt is sometimes a single paragraph two thousand characters long
    (S2 mandates content, not layout), and a unit that big is not one fact -- an operator
    handed it would rewrite half the specification in one edit.  Sentence boundaries are a
    property of text, like `spec_blocks`' blank lines: a full stop followed by whitespace
    and a capital opens a new sentence, while a decimal point or a lower-case continuation
    does not.  Fragments shorter than a clause are folded into their neighbour by the
    minimum-length rule.
    """
    text = surface.text
    lower, upper = (within.start, within.end) if within else (0, len(text))
    cuts = [lower] + [match.end() for match in _SENTENCE_END.finditer(text)
                      if lower <= match.start() < upper] + [upper]
    units: list[Unit] = []
    for index in range(len(cuts) - 1):
        start, stop = _trimmed(text, cuts[index], cuts[index + 1])
        body = text[start:stop].strip()
        if len(body) < 40 and units:
            previous = units[-1]
            units[-1] = Unit(previous.id, previous.surface,
                             Span(previous.span.start, stop, kind), kind,
                             previous.label, previous.payload)
            continue
        if not body:
            continue
        units.append(Unit(f"{kind}:{len(units) + 1}", surface.name,
                          Span(start, stop, kind), kind,
                          " ".join(body.split())[:70], {}))
    return units


# The prompt's own statement of the signature -- "procedure named `sp` with parameters in
# this exact order: para_x of type integer, ..." -- in either of the shapes S2 writes it.
# The signature itself is frozen by segmentation (design 2.4); this catches the *prose*
# that restates it in the body, so that no operator can rename a parameter or retype one
# by rewriting a sentence about it.
PARAMETER_STATEMENT = re.compile(r"\bparameters?\b.*\bpara_\w+|\bnamed\s+`?sp`?\b",
                                 re.I | re.S)

# Nothing but a list marker, or nothing at all.
_MARKER_ONLY = re.compile(r"^[ \t]*(?:[-*\u2022]|\d+[.)]|[a-z][.)])?[ \t]*$")


def _renumber(units: list[Unit], kind: str) -> list[Unit]:
    return [Unit(f"{kind}:{index + 1}", unit.surface, unit.span, unit.kind, unit.label,
                 unit.payload)
            for index, unit in enumerate(units)]


def prose_units(surface: Surface, *, kind: str = "requirement", minimum: int = 6,
                exclude=None, within: Span | None = None) -> list[Unit]:
    """Units of a specification written as prose: blank-line blocks, or sentences.

    Four sub-scenarios carry their specification as prose a model wrote to a *content*
    contract rather than a layout one -- A1's and A3's and A5's prompts, B1's ticket.
    This is the shared two-stage read they all need, and both stages are the primitives
    above rather than anything new: `spec_blocks` (blank lines, with a block's list items
    broken out) and, when that yields too few, `sentences` inside each block.

    `minimum` is a judgement about *this text*, not an assumption about its layout: a
    single-paragraph specification two thousand characters long is one block, and a unit
    that big is not one fact -- an operator handed it rewrites half the specification in
    one edit.  `sentences`' docstring makes the same argument.

    Note for whoever reads this next to implementation 4.4's standing rule ("tighten the
    single-turn prompt, do not add tolerance to the extractor").  This is not tolerance
    for an unmandated layout.  `single/prompts.py` mandates the *opposite* of a layout for
    these four: T2/T4 make the register colloquial and `T1_B1_CHANGE` requires "continuous
    prose, **not** a numbered list".  Blank lines and sentence boundaries are properties
    of text, so reading prose as prose adds no structural assumption at all -- it removes
    the one that was wrong.
    """
    units = spec_blocks(surface, kind=kind, within=within)
    if len(units) < minimum:
        units = []
        for block in spec_blocks(surface, kind="block", within=within):
            units += sentences(surface, kind=kind, within=block.span)
        units = _renumber(units, kind)
    # A ticket that puts "1." on its own line and the change in the paragraph under it
    # yields a unit whose entire text is "1.".  That states nothing, so an operator asked
    # to jargonise or mask it can only fail, and a contradiction pointed at it has nothing
    # to disagree with.  Dropping it is not a layout judgement -- a passage with no word
    # in it is not a fact under any layout.
    units = [unit for unit in units if not _MARKER_ONLY.match(unit.text(surface))]
    if exclude is not None:
        units = [unit for unit in units if not exclude(unit.text(surface))]
    return _renumber(units, kind)
