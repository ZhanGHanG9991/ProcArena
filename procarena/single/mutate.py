"""Breaking a procedure on purpose, in the ways the corpus breaks them.

B3's material is a defective procedure, and the corpus's own `mutations` field names the
vocabulary: 26 rules across `postgres_b3`, split into a `syntax` family that stops the
procedure being created at all and a `semantic` family that creates cleanly and then does
the wrong thing.  The rules below are that vocabulary, re-implemented against the enhanced
gold, because the corpus's spans point into the *original* one (design 1.1).

Every mutation is a span replacement, recorded both where it was applied and where it
landed, so `unmutate` is exact rather than approximate.  That matters: the single-turn
design ties B3 to the gold by `unmutate(buggy, mutations) == modified_plsql`, and a
reversal that is merely close reports a builder bug as a solver failure.  The span
mechanics themselves are `common/edits.py`, shared with the multi-turn stage, which rests
its whole verification on the same property; what is B3's own is the rule vocabulary
below and the two names this module keeps for it.

Nothing here decides whether a defect is *real*.  Drawing is cheap and blind; the recipe
confirms against the server that a syntax draw actually fails to create and a semantic
draw actually diverges under EX, and redraws when it does not.
"""

from __future__ import annotations

import random
import re
from dataclasses import dataclass, field

from ..common import edits
from ..common.edits import Edit
from .carve import Span, code_span, scan, statements

_WORD = re.compile(r"[A-Za-z_][A-Za-z_0-9$#]*")


@dataclass
class Mutation(Edit):
    """An `Edit` that also remembers which rule drew it."""

    rule: str = ""
    family: str = ""       # "syntax" | "semantic"


@dataclass
class Draw:
    text: str
    mutations: list[Mutation] = field(default_factory=list)


# --- candidate finders ----------------------------------------------------------------
# Each returns [(start, end, replacement)] for one rule, over the code region only: the
# CREATE header is not the corpus's target and breaking it makes every defect the same
# defect.

def _region(sql: str) -> Span:
    return code_span(sql)


def _words(sql: str, region: Span):
    return scan(sql, region.start, region.end)


def _semicolons(sql: str, region: Span) -> list[int]:
    return [index for index in range(region.start, region.end) if sql[index] == ";"]


def _drop_semicolon(sql, region):
    return [(index, index + 1, "") for index in _semicolons(sql, region)]


def _replace_semicolon_with_comma(sql, region):
    return [(index, index + 1, ",") for index in _semicolons(sql, region)]


def _replace_comma_with_semicolon(sql, region):
    return [(index, index + 1, ";")
            for index in range(region.start, region.end) if sql[index] == ","]


def _drop_keyword(word: str):
    def finder(sql, region):
        return [(token.start, token.end, "")
                for token in _words(sql, region) if token.word == word]
    return finder


def _drop_end_pair(tail: str):
    """`END IF` / `END LOOP` -- drop the whole pair, which unbalances the block."""
    def finder(sql, region):
        tokens = _words(sql, region)
        out = []
        for index, token in enumerate(tokens[:-1]):
            following = tokens[index + 1]
            if token.word == "END" and following.word == tail:
                out.append((token.start, following.end, ""))
        return out
    return finder


def _wrong_block_end(sql, region):
    """`END IF` -> `END LOOP` and back: the block closes with the wrong closer."""
    tokens = _words(sql, region)
    out = []
    for index, token in enumerate(tokens[:-1]):
        following = tokens[index + 1]
        if token.word == "END" and following.word in ("IF", "LOOP"):
            other = "LOOP" if following.word == "IF" else "IF"
            out.append((following.start, following.end, other))
    return out


def _misspell_keyword(sql, region):
    targets = {"SELECT": "SELCT", "UPDATE": "UPDTE", "DELETE": "DELTE",
               "INSERT": "INSRT", "DECLARE": "DECLRE", "CURSOR": "CURSR",
               "FETCH": "FECH", "WHERE": "WHRE"}
    return [(token.start, token.end, targets[token.word])
            for token in _words(sql, region) if token.word in targets]


def _duplicate_keyword(sql, region):
    targets = {"FROM", "WHERE", "SET", "INTO", "THEN", "LOOP"}
    return [(token.start, token.end, f"{sql[token.start:token.end]} "
                                     f"{sql[token.start:token.end]}")
            for token in _words(sql, region) if token.word in targets]


def _drop_paren(char: str):
    def finder(sql, region):
        return [(index, index + 1, "")
                for index in range(region.start, region.end) if sql[index] == char]
    return finder


def _unterminated_identifier(sql, region):
    out = []
    index = region.start
    while index < region.end:
        if sql[index] == '"':
            stop = sql.find('"', index + 1)
            if stop == -1 or stop >= region.end:
                break
            out.append((stop, stop + 1, ""))
            index = stop + 1
            continue
        index += 1
    return out


def _drop_comma(sql, region):
    return [(index, index + 1, "")
            for index in range(region.start, region.end) if sql[index] == ","]


# --- semantic -------------------------------------------------------------------------

_COMPARISONS = [("<=", ">="), (">=", "<="), ("<>", "="), ("!=", "="), ("<", ">"),
                (">", "<")]


def _flip_comparison(sql, region):
    out = []
    index = region.start
    while index < region.end:
        for token, other in _COMPARISONS:
            if sql.startswith(token, index):
                out.append((index, index + len(token), other))
                index += len(token)
                break
        else:
            index += 1
            continue
    return out


def _numbers(sql: str, region: Span):
    return [match for match in
            re.finditer(r"(?<![A-Za-z_0-9$#.])(\d+)(?![\d.])", sql)
            if region.start <= match.start() < region.end]


def _shift_boundary(sql, region):
    return [(match.start(), match.end(), str(int(match.group(1)) + 1))
            for match in _numbers(sql, region)]


def _shift_number(sql, region):
    return [(match.start(), match.end(), str(int(match.group(1)) + 10))
            for match in _numbers(sql, region)]


def _swap_parameter(params: list[str]):
    def finder(sql, region):
        if len(params) < 2:
            return []
        lowered = {name.lower(): name for name in params}
        out = []
        for token in _words(sql, region):
            if token.word.lower() in lowered:
                current = lowered[token.word.lower()]
                other = next(name for name in params if name != current)
                out.append((token.start, token.end, other))
        return out
    return finder


def _drop_dml_statement(sql, region):
    out = []
    for span in statements(sql):
        head = _WORD.search(sql, span.start, span.end)
        if head and head.group(0).upper() in ("UPDATE", "DELETE", "INSERT"):
            out.append((span.start, span.end, ""))
    return out


def _flip_arithmetic(sql, region):
    out = []
    for index in range(region.start, region.end):
        if sql[index] in "+-" and sql[index - 1:index] not in ("=", "<", ">", "(", ""):
            # Not a sign on a literal at the start of an expression.
            if sql[index] == "+":
                out.append((index, index + 1, "-"))
            elif sql[index - 1].isspace() and sql[index + 1:index + 2].isspace():
                out.append((index, index + 1, "+"))
    return out


def _flip_null_test(sql, region):
    out = []
    for match in re.finditer(r"\bIS\s+(NOT\s+)?NULL\b", sql, re.I):
        if not region.start <= match.start() < region.end:
            continue
        out.append((match.start(), match.end(),
                    "IS NULL" if match.group(1) else "IS NOT NULL"))
    return out


def _flip_boolean(sql, region):
    return [(token.start, token.end, "FALSE" if token.word == "TRUE" else "TRUE")
            for token in _words(sql, region) if token.word in ("TRUE", "FALSE")]


def _negate_exists(sql, region):
    out = []
    for match in re.finditer(r"\b(NOT\s+)?EXISTS\b", sql, re.I):
        if not region.start <= match.start() < region.end:
            continue
        out.append((match.start(), match.end(),
                    "EXISTS" if match.group(1) else "NOT EXISTS"))
    return out


SYNTAX_RULES = {
    "drop_semicolon": _drop_semicolon,
    "replace_semicolon_with_comma": _replace_semicolon_with_comma,
    "replace_comma_with_semicolon": _replace_comma_with_semicolon,
    "drop_then": _drop_keyword("THEN"),
    "drop_into": _drop_keyword("INTO"),
    "drop_loop": _drop_keyword("LOOP"),
    "drop_end": _drop_keyword("END"),
    "drop_end_if": _drop_end_pair("IF"),
    "drop_end_loop": _drop_end_pair("LOOP"),
    "wrong_block_end": _wrong_block_end,
    "misspell_keyword": _misspell_keyword,
    "duplicate_keyword": _duplicate_keyword,
    "drop_open_paren": _drop_paren("("),
    "drop_close_paren": _drop_paren(")"),
    "unterminated_identifier": _unterminated_identifier,
    "drop_comma": _drop_comma,
}

SEMANTIC_RULES = {
    "flip_comparison": _flip_comparison,
    "shift_boundary": _shift_boundary,
    "shift_number": _shift_number,
    "drop_dml_statement": _drop_dml_statement,
    "flip_arithmetic": _flip_arithmetic,
    "flip_null_test": _flip_null_test,
    "flip_boolean": _flip_boolean,
    "negate_exists": _negate_exists,
}


def draw(sql: str, family: str, count: int, rng: random.Random,
         params: list[str] | None = None) -> Draw:
    """Apply `count` distinct-rule mutations of one family, or as many as the text allows."""
    rules = dict(SYNTAX_RULES if family == "syntax" else SEMANTIC_RULES)
    if family == "semantic" and params:
        rules["swap_parameter"] = _swap_parameter(params)

    region = _region(sql)
    names = list(rules)
    rng.shuffle(names)

    chosen: list[Mutation] = []
    for name in names:
        if len(chosen) >= count:
            break
        try:
            candidates = rules[name](sql, region)
        except Exception:  # noqa: BLE001 - a finder that trips is simply a rule with no draws
            continue
        rng.shuffle(candidates)
        for start, end, replacement in candidates:
            if any(start < item.end and item.start < end for item in chosen):
                continue
            if sql[start:end] == replacement:
                continue
            chosen.append(Mutation(start, end, sql[start:end], replacement,
                                   rule=name, family=family))
            break

    return Draw(text=apply(sql, chosen), mutations=chosen)


def apply(sql: str, mutations: list[Mutation]) -> str:
    """Apply mutations bottom-up and record where each one landed."""
    return edits.apply(sql, mutations)


def unmutate(text: str, mutations: list[Mutation]) -> str:
    """Put every mutated span back. The inverse of `apply`, and B3's identity check."""
    return edits.revert(text, mutations)
