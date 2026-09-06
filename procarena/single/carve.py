"""Cutting a procedure up without parsing it: statements, slots, and substitution back.

Three recipes carve the gold and one splices it, and all four have to be *exactly*
reversible -- design 2 ties A4, B4 and C1 to the gold by a character-exact identity, and
an identity that is only nearly exact is worth nothing.  So everything here works on
spans into the original string, and every transformation is "replace this span with that
text", which inverts by construction.

The scanner is not a parser.  It walks the text once, skipping the three regions where
keywords do not mean what they say -- comments, single-quoted literals, dollar-quoted
bodies -- and tracks two depths: parentheses, and blocks (`IF`/`LOOP`/`CASE`/`BEGIN`
against their `END`s).  That is enough to find top-level statement boundaries in both
dialects and it is stable under the formatting churn S1 introduces, which matters: six of
the twenty-six PostgreSQL golds are a single line, so nothing here may depend on layout.
"""

from __future__ import annotations

import re
from dataclasses import dataclass

from ..common.plsql import SignatureError, signature

_WORD = re.compile(r"[A-Za-z_][A-Za-z_0-9$#]*")
_NUMBER = re.compile(r"(?<![A-Za-z_0-9$#.])\d+(?:\.\d+)?")
_DOLLAR_TAG = re.compile(r"\$[A-Za-z_0-9]*\$")

# Words that open a block and are closed by an END.  `CASE` is included because the
# expression form closes with END too, so counting it keeps the depth balanced.
_OPENERS = {"IF", "LOOP", "CASE", "BEGIN"}
# Words that follow END and belong to it rather than starting anything.
_END_TAILS = {"IF", "LOOP", "CASE"}


@dataclass(frozen=True)
class Span:
    start: int
    end: int
    kind: str = ""

    def text(self, source: str) -> str:
        return source[self.start:self.end]

    def overlaps(self, other: "Span") -> bool:
        return self.start < other.end and other.start < self.end


@dataclass(frozen=True)
class Token:
    word: str          # upper-cased
    start: int
    end: int
    depth: int         # block depth *before* this token, or after it for a closer
    parens: int
    role: str = "word"  # word | opener | closer | tail  (`tail` is the IF in `END IF`)


def normalize(text: str) -> str:
    """The only normalisation any identity check is allowed to apply (design C1)."""
    return text.replace("\r\n", "\n").replace("\r", "\n")


# --- scanning -------------------------------------------------------------------------

def _skip_noise(text: str, index: int) -> int | None:
    """If `index` opens a comment, a literal or a dollar-quote, return the index past it."""
    if text.startswith("--", index):
        stop = text.find("\n", index)
        return len(text) if stop == -1 else stop + 1
    if text.startswith("/*", index):
        stop = text.find("*/", index + 2)
        return len(text) if stop == -1 else stop + 2
    if text[index] == "'":
        cursor = index + 1
        while cursor < len(text):
            if text[cursor] == "'":
                if text.startswith("''", cursor):
                    cursor += 2
                    continue
                return cursor + 1
            cursor += 1
        return len(text)
    if text[index] == '"':
        stop = text.find('"', index + 1)
        return len(text) if stop == -1 else stop + 1
    if text[index] == "$":
        tag = _DOLLAR_TAG.match(text, index)
        if tag:
            stop = text.find(tag.group(0), tag.end())
            return len(text) if stop == -1 else stop + len(tag.group(0))
    return None


def scan(text: str, start: int = 0, end: int | None = None) -> list[Token]:
    """Every bare word in `text[start:end]`, with the block and paren depth it sits at."""
    end = len(text) if end is None else end
    tokens: list[Token] = []
    depth = parens = 0
    index = start
    pending_end = False
    while index < end:
        jump = _skip_noise(text, index)
        if jump is not None:
            index = min(jump, end)
            continue
        char = text[index]
        if char == "(":
            parens += 1
            index += 1
            continue
        if char == ")":
            parens -= 1
            index += 1
            continue
        match = _WORD.match(text, index)
        if not match:
            index += 1
            continue
        word = match.group(0).upper()
        if pending_end:
            pending_end = False
            if word in _END_TAILS:
                tokens.append(Token(word, match.start(), match.end(), depth, parens,
                                    "tail"))
                index = match.end()
                continue
        if word == "END":
            depth -= 1
            pending_end = True
            tokens.append(Token(word, match.start(), match.end(), depth, parens,
                                "closer"))
            index = match.end()
            continue
        role = "opener" if word in _OPENERS else "word"
        tokens.append(Token(word, match.start(), match.end(), depth, parens, role))
        if role == "opener":
            # `END IF` / `END LOOP` were consumed above, so any opener here is real.
            depth += 1
        index = match.end()
    return tokens


# --- the procedure body ---------------------------------------------------------------

class BodyError(ValueError):
    """The outer BEGIN ... END block could not be located."""


_HEADER = re.compile(r"\bPROCEDURE\s+(?:\"?[\w$#]+\"?\s*\.\s*)?\"?[\w$#]+\"?\s*\(",
                     re.IGNORECASE)


def code_span(sql: str) -> Span:
    """The region holding the routine's own code, with the wrapper stripped off.

    PL/pgSQL puts the whole routine inside a `$$ ... $$` literal, and a scanner that
    treats dollar-quotes as opaque -- which it must, or a `$$` inside a string would
    reopen the body -- cannot see anything at all until that outer pair is peeled off
    first.  Oracle has no wrapper, so the code runs from `IS`/`AS` to the end.
    """
    header = _HEADER.search(sql)
    start = 0
    if header:
        depth = 0
        for index in range(header.end() - 1, len(sql)):
            if sql[index] == "(":
                depth += 1
            elif sql[index] == ")":
                depth -= 1
                if depth == 0:
                    start = index + 1
                    break

    tag = _DOLLAR_TAG.search(sql, start)
    if tag:
        closing = sql.find(tag.group(0), tag.end())
        return Span(tag.end(), closing if closing != -1 else len(sql), "code")

    opener = re.compile(r"\b(?:IS|AS)\b", re.IGNORECASE).search(sql, start)
    return Span(opener.end() if opener else start, len(sql), "code")


def body_span(sql: str) -> Span:
    """The statement region of the outermost BEGIN block, excluding BEGIN and END.

    Excluding them is what makes a carved body safe to hand back: the header, the
    declarations and the block delimiters are structure the solver is never asked to
    invent, and the signature in particular is frozen by design 3.
    """
    code = code_span(sql)
    tokens = scan(sql, code.start, code.end)
    opener = next((token for token in tokens
                   if token.word == "BEGIN" and token.depth == 0), None)
    if opener is None:
        raise BodyError("no top-level BEGIN")
    closer = next((token for token in tokens
                   if token.word == "END" and token.depth == 0
                   and token.start > opener.end), None)
    if closer is None:
        raise BodyError("no END matching the top-level BEGIN")
    return Span(opener.end, closer.start, "body")


def statements(sql: str, region: Span | None = None) -> list[Span]:
    """Top-level statements of the body, one span each.

    A compound statement is one span: `IF ... END IF;` does not split at the semicolons
    inside it, because every `;` in there sits at a non-zero block depth.
    """
    region = region or body_span(sql)
    key = (id(sql), region.start, region.end)
    cached = _STATEMENT_CACHE.get(key)
    if cached is not None and _STATEMENT_CACHE_KEEP.get(key) is sql:
        return cached

    spans: list[Span] = []
    depth = parens = 0
    pending_end = False
    cursor = index = region.start
    while index < region.end:
        jump = _skip_noise(sql, index)
        if jump is not None:
            index = min(jump, region.end)
            continue
        char = sql[index]
        if char == "(":
            parens += 1
            index += 1
            continue
        if char == ")":
            parens -= 1
            index += 1
            continue
        if char == ";" and depth == 0 and parens == 0:
            if sql[cursor:index + 1].strip():
                spans.append(Span(cursor, index + 1, "statement"))
            cursor = index + 1
            index += 1
            continue
        match = _WORD.match(sql, index)
        if not match:
            index += 1
            continue
        word = match.group(0).upper()
        if pending_end:
            pending_end = False
            if word in _END_TAILS:
                index = match.end()
                continue
        if word == "END":
            depth -= 1
            pending_end = True
        elif word in _OPENERS:
            depth += 1
        index = match.end()
    if sql[cursor:region.end].strip():
        spans.append(Span(cursor, region.end, "statement"))

    _STATEMENT_CACHE[key] = spans
    _STATEMENT_CACHE_KEEP[key] = sql
    return spans


# Carving one procedure asks for its statement list dozens of times; the text never
# changes underneath, so the second question is free.  Keyed by id() plus a reference to
# the string itself, since an id can be reused once the original is collected.
_STATEMENT_CACHE: dict = {}
_STATEMENT_CACHE_KEEP: dict = {}


# --- slots ----------------------------------------------------------------------------

def literal_spans(sql: str, region: Span) -> list[Span]:
    """String and numeric literals inside `region`, in order."""
    spans: list[Span] = []
    index = region.start
    while index < region.end:
        char = sql[index]
        if sql.startswith("--", index) or sql.startswith("/*", index) or char == '"':
            jump = _skip_noise(sql, index)
            index = min(jump if jump is not None else index + 1, region.end)
            continue
        if char == "'":
            jump = _skip_noise(sql, index)
            stop = min(jump if jump is not None else index + 1, region.end)
            spans.append(Span(index, stop, "text"))
            index = stop
            continue
        match = _NUMBER.match(sql, index)
        if match and match.end() <= region.end:
            spans.append(Span(match.start(), match.end(), "number"))
            index = match.end()
            continue
        index += 1
    return spans


def parameter_spans(sql: str, region: Span, params: list[str]) -> list[Span]:
    """Every reference to a declared parameter inside `region`.

    Case-insensitive, because both dialects fold unquoted identifiers and the corpus
    writes `para_StuID` in the header and `para_StuID` in the body but need not.
    """
    lowered = {name.lower(): name for name in params}
    spans = []
    for token in scan(sql, region.start, region.end):
        if token.word.lower() in lowered:
            spans.append(Span(token.start, token.end, lowered[token.word.lower()]))
    return spans


def _statement_end(sql: str, region: Span, offset: int) -> int:
    """The offset of the `;` closing the *innermost* statement `offset` sits in.

    Innermost, not top-level: a `WHERE` inside an `IF` belongs to the DELETE it is part
    of, and taking the enclosing `IF`'s end instead would swallow the `END IF` into the
    slot -- turning a semantics slot into a structure slot, which is the one thing the
    A4 policy must never do.
    """
    best: Span | None = None
    for level in regions(sql, region):
        for span in statements(sql, level):
            if span.start <= offset < span.end:
                if best is None or (span.end - span.start) < (best.end - best.start):
                    best = span
    if best is None:
        return region.end
    return best.end - 1 if sql[best.end - 1] == ";" else best.end


def expression_slots(sql: str, region: Span, *, targets: bool = False) -> list[Span]:
    """A4's slot policy: predicates, branch conditions, and assigned expressions.

    Structure stays, semantics go.  What is *not* taken is as deliberate as what is:
    `WHERE CURRENT OF <cursor>` and `EXIT WHEN NOT FOUND` are control flow wearing a
    predicate's clothes, and blanking them would remove the very structure the template
    exists to preserve.

    `targets` adds the fourth kind the design names (4, A4): the column an assignment
    writes *to*, not just the expression it writes.  Left verbatim, `SET "product_color"
    = {SLOT_5}` tells the solver which column the blank belongs to, and at rounds=6 that
    hint sits beside 366 of the 66 golds' assignments.  Taking it withholds nothing --
    the slot dictionary still names the column, as it names every other slot -- there is
    simply more to fill in, which is the one difficulty knob this scenario has (`_slots`
    in recipes/a4).  Off by default: the default pipeline stays the designed one.
    """
    tokens = scan(sql, region.start, region.end)
    spans: list[Span] = []

    for index, token in enumerate(tokens):
        following = tokens[index + 1] if index + 1 < len(tokens) else None

        if token.word == "WHERE":
            if following is not None and following.word == "CURRENT":
                continue
            stop = _statement_end(sql, region, token.end)
            if stop > token.end:
                spans.append(Span(token.end, stop, "predicate"))
            continue

        if token.word in ("IF", "ELSIF", "ELSEIF") and token.role != "tail":
            # `role == "tail"` is the IF in `END IF`, which opens nothing. Reading it as
            # a branch takes the span from there to the *next* block's THEN, swallowing
            # every closer in between.
            then = next((later for later in tokens[index + 1:]
                         if later.word == "THEN"), None)
            if then is not None and then.start > token.end:
                spans.append(Span(token.end, then.start, "condition"))
            continue

        if token.word == "SET":
            stop = _statement_end(sql, region, token.end)
            spans.extend(_set_values(sql, token.end, stop, targets=targets))

    for match in re.finditer(r":=", sql[region.start:region.end]):
        start = region.start + match.end()
        stop = _statement_end(sql, region, start)
        if stop > start:
            spans.append(Span(start, stop, "assignment"))

    trimmed = [Span(*_trim(sql, span.start, span.end), span.kind) for span in spans]
    return _disjoint(trimmed)


def _set_values(sql: str, start: int, stop: int, *,
                targets: bool = False) -> list[Span]:
    """`col = expr [, col = expr]*` -- the expressions, and the columns when asked.

    The target runs from wherever the pair began (just past `SET`, or just past the
    comma that ended the previous pair) up to the `=`; the value runs from the `=` to
    the next depth-0 comma, the `WHERE`, or the end of the statement.  Both are trimmed,
    so the separators themselves stay in the template and substitution still inverts.
    """
    spans: list[Span] = []
    depth = 0
    index = start
    value_from: int | None = None
    target_from: int | None = start
    while index < stop:
        jump = _skip_noise(sql, index)
        if jump is not None:
            index = min(jump, stop)
            continue
        char = sql[index]
        if char == "(":
            depth += 1
        elif char == ")":
            depth -= 1
        elif char == "=" and depth == 0 and sql[index - 1] not in "<>!:" \
                and sql[index + 1:index + 2] != "=":
            if targets and target_from is not None:
                spans.append(Span(target_from, index, "target"))
            target_from = None
            value_from = index + 1
        elif char == "," and depth == 0 and value_from is not None:
            spans.append(Span(value_from, index, "value"))
            value_from = None
            target_from = index + 1
        else:
            word = _WORD.match(sql, index)
            if word and word.group(0).upper() == "WHERE" and depth == 0:
                if value_from is not None:
                    spans.append(Span(value_from, word.start(), "value"))
                    value_from = None
                break
            if word:
                index = word.end()
                continue
        index += 1
    if value_from is not None:
        spans.append(Span(value_from, stop, "value"))
    return [Span(*_trim(sql, span.start, span.end), span.kind) for span in spans]


def _trim(sql: str, start: int, end: int) -> tuple[int, int]:
    while start < end and sql[start].isspace():
        start += 1
    while end > start and sql[end - 1].isspace():
        end -= 1
    return start, end


def _disjoint(spans: list[Span]) -> list[Span]:
    """Keep the outermost of any overlapping group: earliest start, then longest."""
    kept: list[Span] = []
    for span in sorted(spans, key=lambda item: (item.start, -(item.end - item.start))):
        if span.end <= span.start:
            continue
        if any(span.overlaps(other) for other in kept):
            continue
        kept.append(span)
    return sorted(kept, key=lambda item: item.start)


# --- substitution ---------------------------------------------------------------------

def replace(sql: str, replacements: list[tuple[Span, str]]) -> str:
    """Apply span replacements to `sql`. Spans must not overlap."""
    for span, _ in replacements:
        for other, _ in replacements:
            if span is not other and span.overlaps(other):
                raise ValueError(f"overlapping spans: {span} and {other}")
    out = sql
    for span, text in sorted(replacements, key=lambda item: -item[0].start):
        out = out[:span.start] + text + out[span.end:]
    return out


def substitute(template: str, bindings: dict[str, str]) -> str:
    """Put the bindings back. The inverse of `replace`, and what every identity check runs.

    Longest placeholder first, so `{SLOT_1}` can never be matched inside `{SLOT_12}`.
    """
    out = template
    for name in sorted(bindings, key=len, reverse=True):
        out = out.replace(name, bindings[name])
    return out


def parameters(sql: str) -> list[str]:
    """Parameter names, in signature order."""
    try:
        declared = signature(sql)
    except SignatureError:
        return []
    names = []
    for param in declared.text[declared.text.index("(") + 1:-1].split(","):
        word = _WORD.match(param.strip())
        if word:
            names.append(word.group(0))
    return names


# --- nested statement regions ---------------------------------------------------------

_BRANCH_BOUNDARY = {"ELSE", "ELSIF", "ELSEIF", "EXCEPTION"}


def regions(sql: str, root: Span | None = None) -> list[Span]:
    """Every statement-list region: the body, and the inside of each branch and loop.

    B4 carves a hole out of a *run of sibling statements*, and in a procedure whose body
    is one big `IF`, the only run worth cutting lives one level down.  Rather than special
    case that, every level is offered and the recipe picks the one with the most siblings.
    """
    root = root or body_span(sql)
    found = [root]
    tokens = scan(sql, root.start, root.end)

    for index, token in enumerate(tokens):
        if token.role == "opener" and token.word in ("LOOP", "BEGIN"):
            inner = token.depth + 1
            start = token.end
        elif token.word in ("THEN", "ELSE") and token.role == "word":
            inner = token.depth
            start = token.end
        else:
            continue

        stop = root.end
        for later in tokens[index + 1:]:
            if later.depth < inner:
                stop = later.start
                break
            if later.depth == inner and later.word in _BRANCH_BOUNDARY \
                    and later.role == "word":
                stop = later.start
                break
        if stop > start and sql[start:stop].strip():
            found.append(Span(start, stop, "region"))

    return _disjoint_regions(found)


def _disjoint_regions(found: list[Span]) -> list[Span]:
    seen: dict[tuple[int, int], Span] = {}
    for span in found:
        seen.setdefault((span.start, span.end), span)
    return sorted(seen.values(), key=lambda item: (item.start, item.end))
