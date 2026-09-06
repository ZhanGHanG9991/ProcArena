"""Reading a stored procedure without a parser: the signature, and the complexity vector.

Both gates in design 2.3 are decided here, and both are decided on the *text* of the
procedure.  A real PL/SQL parser would be better and is not worth it: G0 needs the
parameter list and G1 needs monotone counts, and everything below is stable under the
formatting churn a model introduces between rounds.

The one thing that must be right is what the counters are counted *over*.  A literal like
'DELETE me' or a comment reading `-- no more loops` would otherwise show up as a write or
a loop, so every counter runs over `strip_noise`d text: comments removed, single-quoted
literals blanked.  PostgreSQL's `$$` body delimiters are deliberately left alone -- they
quote the whole procedure, and stripping them would leave nothing to count.

Every axis is a *proxy*, and the design says so.  G1 accepts iff some axis rises and none
falls, which needs the counts to move in the right direction, not to be exact.
"""

from __future__ import annotations

import re
from dataclasses import dataclass

# --- normalisation ------------------------------------------------------------------

_LINE_COMMENT = re.compile(r"--[^\n]*")
_BLOCK_COMMENT = re.compile(r"/\*.*?\*/", re.S)
# '' is PL/SQL's escaped quote, so it must be consumed inside the literal, not treated
# as a closing-then-opening pair.
_LITERAL = re.compile(r"'(?:''|[^'])*'", re.S)


def strip_noise(sql: str) -> str:
    """Comments removed and string literals blanked, so keyword counts mean something."""
    text = _BLOCK_COMMENT.sub(" ", sql)
    text = _LINE_COMMENT.sub(" ", text)
    return _LITERAL.sub("''", text)


# --- G0: the frozen signature -------------------------------------------------------

_PROC = re.compile(r"\bPROCEDURE\s+(?:\"?[\w$#]+\"?\s*\.\s*)?\"?([\w$#]+)\"?\s*\(",
                   re.IGNORECASE)


class SignatureError(ValueError):
    """No `sp(...)` parameter list could be read out of the procedure text."""


def _balanced(text: str, open_at: int) -> str:
    """The contents of the parenthesis group starting at `open_at`."""
    depth = 0
    for index in range(open_at, len(text)):
        char = text[index]
        if char == "(":
            depth += 1
        elif char == ")":
            depth -= 1
            if depth == 0:
                return text[open_at + 1:index]
    raise SignatureError("unbalanced parentheses in the parameter list")


def _split_params(params: str) -> list[str]:
    """Top-level commas only -- `numeric(10,2)` and `VARCHAR2(50)` contain their own."""
    parts, depth, current = [], 0, []
    for char in params:
        if char == "(":
            depth += 1
        elif char == ")":
            depth -= 1
        if char == "," and depth == 0:
            parts.append("".join(current))
            current = []
        else:
            current.append(char)
    parts.append("".join(current))
    return [part.strip() for part in parts if part.strip()]


def _canonical(param: str) -> str:
    """Case- and whitespace-insensitive form of one parameter declaration.

    Normalised rather than compared byte-for-byte because a model that reformats the
    header while leaving the parameters alone has not changed the signature, and killing
    a record over a line break would be a gate on typography.  A renamed parameter, a
    retyped one, an added or dropped one all still differ here.
    """
    text = re.sub(r"\s+", " ", param.strip().lower())
    return re.sub(r"\s*([(),])\s*", r"\1", text)


# A parameter mode written *before* the name, which is PostgreSQL's order.  Oracle writes
# it after (`para_x IN VARCHAR2`), so the name is not always the first token.
_MODES = {"in", "out", "inout", "variadic"}


def _anonymise(declaration: str, position: int) -> str:
    """One parameter declaration with its name replaced by its position.

    Everything the call suite depends on survives -- mode, type, length, default, and the
    order -- because the grading calls are positional (`CALL sp(1010, 'M', 1, ...)`).  What
    goes is the name, which in this corpus routinely carries the answer: a parameter called
    `para_team_short_name` names the column the solver was supposed to find.
    """
    tokens = declaration.split()
    if not tokens:
        return f"arg{position}"
    if len(tokens) == 1:
        # A bare type with no name: keep it, and give it a name it did not have.
        return f"arg{position} {tokens[0]}"
    if tokens[0].lower() in _MODES:
        return " ".join([tokens[0], f"arg{position}", *tokens[2:]])
    return " ".join([f"arg{position}", *tokens[1:]])


@dataclass(frozen=True)
class Signature:
    name: str
    params: tuple[str, ...]      # canonical forms, in order
    text: str                    # as written, for prompts
    declarations: tuple[str, ...] = ()   # as written, one per parameter

    @property
    def anonymous(self) -> str:
        """`sp(arg1 integer, arg2 text, ...)` -- the interface without the vocabulary.

        Kept in the `name(...)` shape with balanced parentheses because
        `multi/surfaces.signature_spans` finds the parameter list by scanning for `sp(`
        and matching brackets, and the multi-turn stage freezes whatever it finds.
        """
        parts = [_anonymise(part, index)
                 for index, part in enumerate(self.declarations, 1)]
        return f"{self.name}({', '.join(parts)})"

    def __eq__(self, other: object) -> bool:
        return (isinstance(other, Signature)
                and self.name.lower() == other.name.lower()
                and self.params == other.params)

    def __hash__(self) -> int:
        return hash((self.name.lower(), self.params))


def signature(sql: str) -> Signature:
    """The `sp(...)` header of a procedure. Raises SignatureError if there is none."""
    clean = strip_noise(sql)
    match = _PROC.search(clean)
    if not match:
        raise SignatureError("no CREATE PROCEDURE <name>( found")
    params = _balanced(clean, match.end() - 1)
    declarations = _split_params(params)
    return Signature(
        name=match.group(1),
        params=tuple(_canonical(part) for part in declarations),
        text=f"{match.group(1)}({', '.join(declarations)})",
        declarations=tuple(declarations),
    )


# --- G1: the complexity vector ------------------------------------------------------

AXES = ("writes", "branches", "loops", "cursors", "handlers", "predicates", "locals")

_WRITES = (
    re.compile(r"\bINSERT\s+INTO\b", re.I),
    # `FOR UPDATE` is a locking clause on a SELECT, not a write.
    re.compile(r"(?<!FOR )\bUPDATE\s+(?!SET\b)[\"\w]", re.I),
    re.compile(r"\bDELETE\s+FROM\b", re.I),
    re.compile(r"\bMERGE\s+INTO\b", re.I),
)
_IF = re.compile(r"(?<!END )\bIF\b", re.I)
_ELSIF = re.compile(r"\b(?:ELSIF|ELSEIF)\b", re.I)
# A loop opener: `FOR .. LOOP`, `WHILE .. LOOP` and a bare `LOOP` all open with the same
# token, and counting that token is exact where counting FOR/WHILE separately would
# double-count `FOR x IN .. LOOP`.
_LOOP = re.compile(r"(?<!END )\bLOOP\b", re.I)
_CURSOR_DECL = re.compile(r"\bCURSOR\b", re.I)
_CURSOR_FOR = re.compile(r"\bFOR\s+[\w$#]+\s+IN\s*\(?\s*SELECT\b", re.I | re.S)
_PREDICATE = re.compile(r"\b(?:WHERE|AND|OR)\b", re.I)
_WHEN = re.compile(r"\bWHEN\b", re.I)
# `CASE` opens an arm-bearing construct; `END CASE` closes one.
_CASE = re.compile(r"(?<!END )\bCASE\b", re.I)
_EXCEPTION = re.compile(r"\bEXCEPTION\b", re.I)
# A declaration region: PL/pgSQL opens one with DECLARE, PL/SQL's procedure header opens
# one with IS or AS. Either way it runs to the next BEGIN.
_DECL_REGION = re.compile(r"\b(?:DECLARE|IS|AS)\b(.*?)\bBEGIN\b", re.I | re.S)
_DECL_ITEM = re.compile(r"[^;]+;")


def _classify_when(clean: str) -> tuple[int, int]:
    """Split WHEN tokens into CASE arms and EXCEPTION handlers.

    Both dialects spell the two the same (`WHEN <x> THEN`).  What separates them is which
    keyword most recently opened a construct: `EXCEPTION` for a handler, `CASE` for an
    arm.  Nesting works out, because whichever of the two is nearer is the enclosing one.
    """
    cases = [match.start() for match in _CASE.finditer(clean)]
    exceptions = [match.start() for match in _EXCEPTION.finditer(clean)]
    arms = handlers = 0
    for when in _WHEN.finditer(clean):
        position = when.start()
        last_case = max((p for p in cases if p < position), default=-1)
        last_exception = max((p for p in exceptions if p < position), default=-1)
        if last_exception > last_case:
            handlers += 1
        elif last_case >= 0:
            arms += 1
    return arms, handlers


def _locals(clean: str) -> int:
    total = 0
    for region in _DECL_REGION.finditer(clean):
        total += len(_DECL_ITEM.findall(region.group(1)))
    return total


def complexity(sql: str) -> dict[str, int]:
    """The seven-axis vector of design 2.3, over comment- and literal-stripped text."""
    clean = strip_noise(sql)
    arms, handlers = _classify_when(clean)
    return {
        "writes": sum(len(pattern.findall(clean)) for pattern in _WRITES),
        "branches": len(_IF.findall(clean)) + len(_ELSIF.findall(clean)) + arms,
        "loops": len(_LOOP.findall(clean)),
        "cursors": len(_CURSOR_DECL.findall(clean)) + len(_CURSOR_FOR.findall(clean)),
        "handlers": handlers,
        "predicates": len(_PREDICATE.findall(clean)),
        "locals": _locals(clean),
    }


@dataclass(frozen=True)
class Gain:
    """The G1 verdict, with the per-axis detail a retry prompt needs to be actionable."""

    accepted: bool
    before: dict[str, int]
    after: dict[str, int]
    risen: tuple[str, ...]
    fallen: tuple[str, ...]

    def reason(self) -> str:
        if self.accepted:
            return ""
        if self.fallen:
            drops = ", ".join(
                f"{axis} {self.before[axis]} -> {self.after[axis]}" for axis in self.fallen
            )
            return f"the rewrite made the procedure simpler on: {drops}"
        return "the rewrite left every complexity axis unchanged"


def gain(before: str, after: str) -> Gain:
    """G1: accept iff at least one axis strictly increases and no axis decreases."""
    left, right = complexity(before), complexity(after)
    risen = tuple(axis for axis in AXES if right[axis] > left[axis])
    fallen = tuple(axis for axis in AXES if right[axis] < left[axis])
    return Gain(bool(risen) and not fallen, left, right, risen, fallen)
