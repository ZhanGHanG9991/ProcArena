"""The requirement inventory: what the procedure must do, in words that carry no code.

This is what the `loc` fallback answers from (user-simulator design 3.3a).  BIRD-INTERACT's
LOC answers an unmatched question by locating and returning the relevant fragment of the
ground-truth SQL, which hands the solver a piece of the thing being measured.  The
inventory exists so that a fallback can be useful without ever holding the gold at all:
the gold is read **here**, once, at construction time, and what leaves this module is
prose.

Two properties are enforced rather than requested, because a prompt is not a guarantee:

* **no code reaches the file.**  `lint` holds the tokens that occur in the gold and
  nowhere the solver can look, plus a table of code shapes, and it runs inside `validate`
  -- an item that names a local variable or writes out a statement never becomes a file.
  The same `lint` runs again at episode time over whatever the fallback generates, so the
  guarantee does not depend on the inventory being the only thing that speaks.
* **no oracle entry is answerable twice.**  `covers_of` marks every item that states a
  fact some perturbation removed.  Marked items are disabled at run time, which is what
  stops a solver rephrasing its way past F2 and collecting the perturbed fact from the
  fallback instead.  That is a *measurement* leak rather than a code leak, and it is the
  quieter of the two: nothing in the reply looks wrong.

Items are marked rather than deleted, because the tier transform (design 10.2) drops
oracle entries from a built task and an item covered only by a dropped entry is answerable
again the moment it goes.  `Task.available_requirements` decides that against the oracle
it actually loaded.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from typing import Iterable

from ..common.ask import ask
from ..common.plsql import SignatureError, complexity, signature, strip_noise
from .ops.common import content_words

PREFIX = "N"
MAX_ITEMS = 12
# Below this the reply is retried rather than kept. An inventory of two items is not a
# channel; it is a channel that says "no note covers that" to almost everything.
MIN_ITEMS = 3
TITLE_CHARS = 80
TEXT_CHARS = 400

# Rule 2 of `covers_of`.  Loose on purpose: a false positive costs one item of fallback
# coverage, a false negative hands over a perturbed fact.
CONTAINMENT = 0.6
CONTAINMENT_WORDS = 3

_WORD = re.compile(r"[A-Za-z_][A-Za-z_0-9$#]*")
_LINE_COMMENT = re.compile(r"--[^\n]*")
_BLOCK_COMMENT = re.compile(r"/\*.*?\*/", re.S)
_INTEGER = re.compile(r"^\d+$")
# An opening quote never follows a word character -- that is a possessive -- and a literal
# never runs across a line. See `values`.
_QUOTED = re.compile(r"(?<![A-Za-z0-9_])'((?:''|[^'\n])*)'")
_NUMBER = re.compile(r"(?<![\w.])\d+(?:\.\d+)?(?![\w.])")
_BACKTICKED = re.compile(r"`[^`\n]+`")

# Words that are SQL rather than gold: they occur in every procedure ever written, so
# they say nothing about *this* one and a requirement is free to use them.
SQL_KEYWORDS = {
    "select", "insert", "update", "delete", "merge", "from", "where", "and", "not",
    "null", "into", "values", "set", "join", "inner", "outer", "left", "right", "full",
    "cross", "using", "group", "order", "having", "limit", "offset", "distinct",
    "union", "intersect", "except", "case", "when", "then", "else", "end", "begin",
    "declare", "cursor", "open", "fetch", "close", "loop", "while", "for", "exit",
    "return", "returning", "exception", "raise", "commit", "rollback", "create",
    "replace", "procedure", "function", "language", "plpgsql", "call", "perform",
    "count", "sum", "avg", "min", "max", "coalesce", "cast", "integer", "numeric",
    "varchar", "text", "boolean", "date", "timestamp", "record", "rowtype", "type",
    "asc", "desc", "exists", "between", "like", "elsif", "elseif", "found", "true",
    "false", "table", "column", "row", "rows", "add", "sub", "temp", "tmp",
}

# The prose a requirement is made of.  Kept separate from `ops.common._STOPWORDS`, which
# is tuned for a different question.
_STOPWORDS = {
    "the", "and", "for", "with", "that", "this", "then", "when", "where", "which",
    "each", "every", "all", "any", "its", "are", "was", "were", "been", "being",
    "after", "before", "into", "from", "same", "must", "shall", "should", "will",
    "value", "values", "there", "their", "them", "they", "than", "such", "only",
    "does", "done", "has", "have", "had", "not", "but", "also", "both", "over",
}

_SHAPES = (
    # Unambiguous code punctuation: nobody writes these in a sentence.
    (re.compile(r":="), "an assignment operator (`:=`)"),
    (re.compile(r"\$\$"), "a PL/pgSQL body delimiter (`$$`)"),
    (re.compile(r"```"), "a code fence"),
    (re.compile(r"\bEND\s+(?:IF|LOOP|CASE)\s*;", re.I), "a block terminator"),
    # Keyword pairs, upper case only.  A requirement that says "update the rating and set
    # the flag" is a sentence and passes; `UPDATE "Player" SET` is a statement and does
    # not.  Case is the whole discrimination, and it is deliberate: what catches
    # lower-case code is the private-token rule, which does not care how it is written.
    (re.compile(r"\bSELECT\b[\s\S]{0,120}?\bFROM\b"), "a SELECT ... FROM query"),
    (re.compile(r"\bINSERT\s+INTO\b"), "an INSERT statement"),
    (re.compile(r"\bDELETE\s+FROM\b"), "a DELETE statement"),
    (re.compile(r"\bUPDATE\b[\s\S]{0,80}?\bSET\b"), "an UPDATE ... SET statement"),
    (re.compile(r"\bCREATE\s+(?:OR\s+REPLACE\s+)?(?:PROCEDURE|FUNCTION|TABLE)\b"),
     "a CREATE statement"),
    (re.compile(r"\bFOR\b[\s\S]{0,80}?\bIN\b[\s\S]{0,80}?\bLOOP\b"), "a FOR ... LOOP"),
)


class InvalidRequirement(ValueError):
    """An inventory item that breaks one of the rules above."""


@dataclass
class Requirement:
    """One thing the procedure must do, and what it is not allowed to be asked about."""

    id: str
    title: str                                      # one clause; the router's only text
    text: str                                       # the answer's only source
    covers: list[str] = field(default_factory=list)  # oracle ids that own this fact
    anchor: dict = field(default_factory=dict)       # gold span; audit only, never a prompt
    source: str = "gold"

    def validate(self, *, private: set[str] | None = None) -> None:
        if not re.fullmatch(rf"{PREFIX}\d+", self.id or ""):
            raise InvalidRequirement(f"{self.id!r}: not an inventory id")
        if not self.title.strip():
            raise InvalidRequirement(f"{self.id}: an item with no title cannot be routed to")
        if not self.text.strip():
            raise InvalidRequirement(f"{self.id}: an item with no text answers nothing")
        if len(self.title) > TITLE_CHARS:
            raise InvalidRequirement(f"{self.id}: the title is {len(self.title)} characters, "
                                     f"over {TITLE_CHARS} -- it is a summary, not a label")
        if len(self.text) > TEXT_CHARS:
            raise InvalidRequirement(f"{self.id}: the text is {len(self.text)} characters, "
                                     f"over {TEXT_CHARS} -- it states more than one thing")
        if private is not None:
            for field_name, value in (("title", self.title), ("text", self.text)):
                problem = lint(value, private)
                if problem:
                    raise InvalidRequirement(f"{self.id}: the {field_name} {problem}")

    def as_record(self) -> dict:
        return {"id": self.id, "title": self.title, "text": self.text,
                "covers": list(dict.fromkeys(self.covers)), "anchor": self.anchor,
                "source": self.source}


def from_record(payload: dict) -> Requirement:
    return Requirement(
        id=payload["id"], title=payload.get("title", ""), text=payload.get("text", ""),
        covers=list(payload.get("covers") or []), anchor=payload.get("anchor") or {},
        source=payload.get("source", "gold"))


def number(items: list[Requirement]) -> list[Requirement]:
    for index, item in enumerate(items, 1):
        item.id = f"{PREFIX}{index}"
    return items


def validate_all(items: list[Requirement], *, private: set[str] | None = None,
                 oracle_ids: Iterable[str] | None = None) -> None:
    for item in items:
        item.validate(private=private)
    ids = [item.id for item in items]
    if len(set(ids)) != len(ids):
        raise InvalidRequirement(f"duplicate inventory ids: {ids}")
    if oracle_ids is not None:
        known = set(oracle_ids)
        for item in items:
            unknown = [entry_id for entry_id in item.covers if entry_id not in known]
            if unknown:
                raise InvalidRequirement(
                    f"{item.id}: covers {unknown}, which are not oracle entries")


# --- the leak lint ---------------------------------------------------------------------

def _uncomment(sql: str) -> str:
    """Comments gone, literals intact -- `strip_noise` blanks the literals we want."""
    return _LINE_COMMENT.sub(" ", _BLOCK_COMMENT.sub(" ", sql))


def values(text: str, *, floor: int = 2) -> set[str]:
    """The values a passage states: quoted strings, numbers, backticked spans -- unquoted.

    Not `ops.common.literals`, and the difference is the apostrophe.  That function reads
    SQL, where `'` opens a literal; this one also reads *prose*, where `'` is possessive,
    and "the Restaurant table's Rating ... the Student table's Sex" parses there as one
    forty-character literal running between the two apostrophes.  Those phantom values
    are not merely noise: one of them was the single letter `s`, which matched the `'s` in
    every other sentence and disabled inventory items at random.  So an opening quote
    preceded by a word character is possessive, not a literal.

    `floor` is where the two callers part company.  The lint wants 2, because a rule that
    fires on the digit 1 fires on every sentence ever written about a loop.  The oracle
    interlock wants 1, because "increased by 1" is exactly the kind of fact a mask removes
    and the cost of being wrong runs the other way: a false positive disables one item of
    fallback coverage, a false negative hands the solver a perturbed fact.
    """
    body = text or ""
    out = set()
    for match in _QUOTED.finditer(body):
        value = match.group(1).replace("''", "'").strip()
        if len(value) >= floor:
            out.add(value)
    for pattern in (_NUMBER, _BACKTICKED):
        for match in pattern.finditer(body):
            value = match.group(0).strip("`").strip()
            if len(value) >= floor:
                out.add(value)
    return out


def private_tokens(gold_plsql: str, *, schema_text: str = "",
                   public: Iterable[str] = ()) -> set[str]:
    """What occurs in the gold and nowhere the solver can look.

    The subtraction is what makes the set usable rather than merely strict.  `rating`,
    `"Player"` and `para_StuID` are all over the gold *and* all over the schema and the
    documents the solver is handed, so a requirement is free to name them -- naming them
    is how a requirement says anything at all.  What survives is the gold's own private
    vocabulary: its local variables, and the literals a perturbation lifted out of the
    documents.

    Single-digit integers are excluded.  `5` occurs in every procedure and in half of all
    English sentences about one, and the fact it belongs to is protected by `covers_of`
    instead -- a lint that fires on the digit 5 fires on everything.
    """
    body = strip_noise(gold_plsql or "")
    words = {match.group(0).lower() for match in _WORD.finditer(body)
             if len(match.group(0)) >= 3}
    found = values(_uncomment(gold_plsql or ""))

    for text in (schema_text, *public):
        if not text:
            continue
        words -= {match.group(0).lower() for match in _WORD.finditer(text)}
        found -= values(text)
    words -= SQL_KEYWORDS
    words -= _STOPWORDS
    try:
        words -= {match.group(0).lower()
                  for match in _WORD.finditer(signature(gold_plsql or "").text)}
    except SignatureError:
        pass
    found = {value for value in found if not _INTEGER.fullmatch(value) or len(value) > 1}
    return words | found


def mentions(text: str, token: str) -> bool:
    """Does this passage state that token?

    Word-like tokens match on word boundaries and everything else on substring, because
    the passage is prose and the token came out of code: a value stored as `'A40'` is
    written `A40` in a sentence, and a check that looked for the quotes would never fire
    on the one place it matters.
    """
    if not token:
        return False
    pattern = (rf"(?<!\w){re.escape(token)}(?!\w)" if _WORD.fullmatch(token)
               else re.escape(token))
    return bool(re.search(pattern, text or "", re.I))


def lint(text: str, private: set[str]) -> str:
    """'' when the passage carries no code. Otherwise what it carries, with the sample.

    The message is written to be pasted into a retry: a model told "it leaked" writes the
    same thing again, and a model told *which token* removes it.
    """
    body = text or ""
    for pattern, name in _SHAPES:
        match = pattern.search(body)
        if match:
            return (f"contains {name}: {match.group(0)[:60]!r}. Say what the procedure "
                    f"must do, in words, without writing any code.")
    for token in sorted(private, key=len, reverse=True):
        if mentions(body, token):
            return (f"names {token!r}, which appears only in the reference solution and "
                    f"nowhere the reader can see. Describe it instead of naming it.")
    return ""


# --- the oracle interlock --------------------------------------------------------------

def protected_values(entry, public: Iterable[str], *, floor: int = 2) -> set[str]:
    """The values this perturbation took out of the solver's view.

    Not every value the entry mentions: a mask whose answer repeats a threshold the next
    paragraph still states has protected nothing, and an item that mentions it is not
    giving anything away.
    """
    sources = [entry.restores.get("text", "") or "", entry.answer or "",
               entry.retracted_claim or ""]
    for side in entry.sides or []:
        sources.append(str(side.get("text", "")))
        sources.append(str(side.get("value", "")))
    held = set()
    for text in sources:
        held |= values(text, floor=floor)
    for text in public:
        held -= values(text or "", floor=floor)
    return held


def covers_of(text: str, entries, public: Iterable[str]) -> list[str]:
    """Which oracle entries this item would answer. Deterministic; no model call."""
    public = list(public)
    mine_words = content_words(text)
    out = []
    for entry in entries:
        # `mentions` rather than a set intersection with `values(text)`: an item states a
        # value the way a sentence does -- "mark it as A40" -- and the quotes it had in
        # the document are gone by then.  Matching only the quoted form would let exactly
        # the well-written items through.
        if any(mentions(text, value)
               for value in protected_values(entry, public, floor=1)):
            out.append(entry.id)
            continue
        theirs = content_words(entry.answer or "")
        shared = mine_words & theirs
        smaller = min(len(mine_words), len(theirs))
        if (len(shared) >= CONTAINMENT_WORDS and smaller
                and len(shared) / smaller >= CONTAINMENT):
            out.append(entry.id)
    return out


# --- P5 --------------------------------------------------------------------------------

def wanted_count(gold_plsql: str) -> int:
    """One item per decision the procedure makes, capped.

    Derived from the complexity vector rather than asked for, so a four-line procedure is
    not handed a target of twelve and does not pad to reach it.
    """
    axes = complexity(gold_plsql or "")
    rough = axes.get("writes", 0) + axes.get("branches", 0) + axes.get("loops", 0) + 2
    return max(3, min(MAX_ITEMS, rough))


def build_inventory(task, perturbed: dict, entries: list, *, client, config,
                    journal) -> tuple[list[Requirement], dict]:
    """P5: read the gold once, write down what it is for, check that no code came along.

    A failure here is not fatal to the task.  The inventory is an optional channel -- a
    task without one is still a complete task, it simply cannot be played with
    `--fallback loc` -- so the reason is recorded and `multi requirements` can fill it in
    later, rather than a whole build being dropped over the last stage.
    """
    from . import prompts  # local: keeps the import graph one-way, as the operators do

    public = list(perturbed.values())
    private = private_tokens(task.gold_plsql,
                             schema_text=(task.db_context or {}).get("schema_text", ""),
                             public=public)
    count = wanted_count(task.gold_plsql)
    feedback = ""
    problem = ""
    best: tuple[list, list] = ([], [])

    for attempt in range(1, config.material_retries + 2):
        prompt = prompts.REQUIREMENTS.format(
            procedure=strip_noise(task.gold_plsql).strip(),
            prompt=task.prompt.strip(),
            schema=((task.db_context or {}).get("schema_text") or "").strip()
                   or "(no schema was rendered for this task)",
            count=count, title_chars=TITLE_CHARS, text_chars=TEXT_CHARS,
            feedback=feedback, JSON=prompts._JSON)
        try:
            parsed = ask(client, journal, prompt, ("requirements",), stage="p5",
                         label=f"p5.a{attempt}", effort=config.p5_effort,
                         model=config.p5_model or None, task=task.task_id)
        except ValueError as error:
            problem = f"unreadable reply: {error}"
            journal.event("p5_reject", attempt=attempt, reason=problem)
            return [], {"status": "unreadable", "detail": problem[:400], "count": 0}

        items, dropped, problem = _parse(parsed.data.get("requirements"), private)
        if len(items) > len(best[0]):
            best = (items, dropped)
        if len(items) >= MIN_ITEMS or (items and attempt > config.material_retries):
            return _finish(best[0], best[1], task, entries, public, private, count,
                           journal, attempt)

        # A dirty item is dropped rather than fatal: the lint firing is the system
        # working, and losing eleven usable items because a twelfth named a masked value
        # is the wrong trade.  The reply is only retried when too little survived.
        problem = problem or "too few of the items were usable"
        journal.event("p5_reject", attempt=attempt, kept=len(items),
                      dropped=len(dropped), reason=problem[:400])
        feedback = prompts.FEEDBACK.format(problem=problem)

    if best[0]:
        return _finish(best[0], best[1], task, entries, public, private, count, journal,
                       config.material_retries + 1)
    return [], {"status": "rejected", "detail": problem[:400], "count": 0, "dropped": 0}


def _finish(items: list, dropped: list, task, entries, public, private, wanted: int,
            journal, attempt: int) -> tuple[list, dict]:
    for item in items:
        item.anchor = _anchor(task.gold_plsql, item.anchor.get("statement", ""))
        item.covers = covers_of(item.text, entries, public)
    number(items)
    try:
        validate_all(items, private=private, oracle_ids={entry.id for entry in entries})
    except InvalidRequirement as error:
        journal.event("p5_reject", attempt=attempt, reason=str(error)[:400])
        return [], {"status": "rejected", "detail": str(error)[:400], "count": 0,
                    "dropped": len(dropped)}
    excluded = sum(1 for item in items if item.covers)
    status = "ok" if not dropped else "partial"
    journal.event("p5", attempt=attempt, count=len(items), excluded=excluded,
                  dropped=len(dropped))
    return items, {"status": status, "count": len(items), "excluded": excluded,
                   "wanted": wanted, "dropped": len(dropped),
                   **({"dropped_why": dropped[:4]} if dropped else {})}


def _parse(payload, private: set[str]) -> tuple[list[Requirement], list[str], str]:
    """The clean items, why the others were dropped, and why the whole reply failed."""
    if not isinstance(payload, list) or not payload:
        return [], [], "the reply had no `requirements` list"
    items, dropped = [], []
    for raw in payload[:MAX_ITEMS]:
        if not isinstance(raw, dict):
            return items, dropped, "`requirements` contained something that is not an object"
        # Provisionally numbered so the item can be put through the same `validate` the
        # file is guarded by -- one definition of a usable item, applied where a failure
        # costs one item instead of the whole reply.
        item = Requirement(id=f"{PREFIX}{len(items) + len(dropped) + 1}",
                           title=str(raw.get("title", "")).strip(),
                           text=str(raw.get("text", "")).strip(),
                           anchor={"statement": str(raw.get("derived_from", "")).strip()})
        try:
            item.validate(private=private)
        except InvalidRequirement as error:
            dropped.append(str(error))
        else:
            items.append(item)
    return items, dropped, ("; ".join(dropped[:2]) if dropped and not items else "")


def _anchor(gold: str, statement: str) -> dict:
    """Where in the gold this item came from -- for auditing an inventory, never a prompt.

    Located here rather than asked for: a model that reports its own character offsets
    reports them wrongly, and the statement it quotes is enough to find them.
    """
    fragment = (statement or "").strip()
    if not fragment:
        return {}
    start = gold.find(fragment)
    if start < 0:
        collapsed = re.sub(r"\s+", " ", fragment)
        start = re.sub(r"\s+", " ", gold).find(collapsed)
        if start < 0:
            return {"statement": fragment[:200]}
    return {"statement": fragment[:200], "span": [start, start + len(fragment)]}
