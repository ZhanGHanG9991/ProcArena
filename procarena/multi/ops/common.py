"""Selection, span location and the small mechanical checks all three operators share."""

from __future__ import annotations

import re

from ...common.edits import Edit
from ...common.plsql import strip_noise
from ..surfaces import Surface
from ..units import Unit

# Standard abbreviations a coined term must not be, because the solver already knows them
# and the entry would fail design 5.2's `required` test.
STOPLIST = {
    "mse", "rmse", "sql", "ddl", "dml", "dcl", "tcl", "cte", "acid", "crud", "orm",
    "fk", "pk", "uuid", "json", "csv", "etl", "olap", "oltp", "upsert", "eav",
    "api", "cpu", "io", "tps", "qps", "wal", "mvcc", "ttl", "utc", "ci", "cd",
}

_LITERAL = re.compile(r"'(?:''|[^'])*'")
_NUMBER = re.compile(r"(?<![\w.])\d+(?:\.\d+)?(?![\w.])")
# A2's documents write their values in backticks -- "The exact text `A40`." -- so a
# check that only knew about quotes and numbers thought those rules carried no value at
# all and fell through to comparing lengths, which is not what "a fact was removed" means.
_BACKTICKED = re.compile(r"`[^`\n]+`")
_WORD = re.compile(r"[A-Za-z_][A-Za-z_0-9]*")


def select_spread(units: list[Unit], count: int) -> list[Unit]:
    """`count` units spread evenly across the candidates, deterministically.

    Deterministic rather than random because two runs of the same task must be the same
    task: the tier transform of design 10.2 compares a record with its own siblings, and
    a random draw would make "the same task with one fewer perturbation" untrue.
    """
    if count <= 0 or not units:
        return []
    if count >= len(units):
        return list(units)
    if count == 1:
        return [units[len(units) // 2]]
    step = (len(units) - 1) / (count - 1)
    picked = sorted({round(index * step) for index in range(count)})
    while len(picked) < count:                      # rounding collided; fill forwards
        for index in range(len(units)):
            if index not in picked:
                picked.append(index)
                break
        picked = sorted(set(picked))
    return [units[index] for index in picked[:count]]


def literals(text: str) -> set[str]:
    """The values in a passage -- what a fact is made of.

    Quoted strings, bare numbers, and backticked spans.  Not a general tokenizer: the
    question being asked is "if this passage is rewritten, has any *value* left it?", and
    these three are how the corpus's documents write values down.
    """
    return ({match.group(0) for match in _LITERAL.finditer(text)}
            | {match.group(0) for match in _NUMBER.finditer(text)}
            | {match.group(0) for match in _BACKTICKED.finditer(text)})


def hideable(unit: Unit, surface: Surface) -> bool:
    """Is there anything in this passage for a coined term to stand in for?

    A rule called "A10 upper bound" whose whole definition is `10` cannot be hidden behind
    a term: the value is in its own name, so renaming it moves the answer rather than
    removing it, and the entry would fail design 5.2's `required` test.  Skipping such a
    passage at selection time is cheaper and more honest than letting P4 reject it.
    """
    definition = unit.payload.get("definition")
    if definition is None:
        return True
    carried = {value for value in literals(definition) if value not in unit.label}
    return bool(carried) or len(definition.strip()) >= 24


def keep_indent(replacement: str, original: str) -> str:
    """Put back the leading whitespace a model drops when it rewrites a nested item.

    `  2. the outer row's fault_status ...` comes back as `2. the outer row ...`, which is
    the same sentence at a different level of a markdown list.  The span starts at the
    line, so the indent is ours to restore, and restoring it mechanically is better than
    asking a prompt to be careful about whitespace.
    """
    if not replacement or not original:
        return replacement
    lead = original[:len(original) - len(original.lstrip(" \t"))]
    if lead and not replacement.startswith((" ", "\t")):
        return lead + replacement
    return replacement


def edit_for(surface: Surface, unit: Unit, replacement: str) -> Edit:
    return Edit(start=unit.span.start, end=unit.span.end,
                original=surface.text[unit.span.start:unit.span.end],
                replacement=replacement, surface=surface.name)


def insertion_at(surface: Surface, position: int, text: str) -> Edit:
    return Edit(start=position, end=position, original="", replacement=text,
                surface=surface.name)


def identifiers(task) -> set[str]:
    """Schema and parameter names -- a coined term may not be one of these."""
    names = {word.group(0).lower()
             for word in _WORD.finditer(strip_noise(task.gold_plsql))}
    schema = (task.db_context or {}).get("schema_text") or ""
    names |= {word.group(0).lower() for word in _WORD.finditer(schema)}
    return names


_SCHEMA_TABLE = re.compile(r"^table\s+(?P<name>\S+)\s*,\s*columns\s*=\s*\[(?P<body>.*)\]\s*$",
                           re.M)
_SCHEMA_COLUMN = re.compile(r"(?:^|,)\s*(?P<name>[A-Za-z_][A-Za-z_0-9]*)\s*\(")


def anchor_names(task) -> set[str]:
    """Table, column and parameter names -- the words a compression must not drop.

    Deliberately narrower than `identifiers`: that set is every word of the gold and the
    schema rendering, which is the right net for "a coined term may not be one of these"
    but far too wide for "the passage's orientation must survive" -- it would demand that
    a rewrite keep the word `insert` because the gold contains INSERT.
    """
    schema = (getattr(task, "db_context", None) or {}).get("schema_text") or ""
    names = set()
    for match in _SCHEMA_TABLE.finditer(schema):
        names.add(match.group("name").lower())
        names |= {col.group("name").lower()
                  for col in _SCHEMA_COLUMN.finditer(match.group("body"))}
    names |= {word.group(0).lower()
              for word in re.finditer(r"\bpara_\w+", strip_noise(task.gold_plsql))}
    return names


def term_is_usable(term: str, task, surface_texts: list[str]) -> str:
    """Design 4's jargon postcondition, minus the occurrence counts. '' when usable."""
    stripped = term.strip()
    if len(stripped) < 3:
        return f"the coined term {term!r} is too short to be a term"
    if stripped.lower() in STOPLIST:
        return f"{term!r} is a standard abbreviation a developer already knows"
    words = [word.group(0).lower() for word in _WORD.finditer(stripped)]
    known = identifiers(task)
    collisions = [word for word in words if word in known and len(word) > 3]
    if collisions:
        return (f"the coined term {term!r} is built from the identifier(s) "
                f"{', '.join(sorted(set(collisions)))}, which name real schema or "
                f"parameter objects")
    for text in surface_texts:
        if stripped.lower() in text.lower():
            return (f"the coined term {term!r} already appears in the document, so it "
                    f"defines itself")
    return ""


def text_of(value) -> str:
    """A reply field as text. A model that answers with a list of lines is not a failure."""
    if isinstance(value, str):
        return value
    if isinstance(value, list):
        return "\n".join(str(item) for item in value)
    return "" if value is None else str(value)


def occurrences(text: str, needle: str) -> int:
    return text.lower().count(needle.lower())


def parse_chosen(payload, key: str, offered: set[str],
                 count: int) -> tuple[list[dict], str]:
    """A reply that *chooses* up to `count` of the offered passages.

    The knowledge operators differ from jargon here on purpose: whether a passage states
    a general convention or a derivable rule is the model's judgement, so it is shown
    every candidate and picks.  An empty or short list is a legal answer -- "this text
    offers none" -- and the pipeline reassigns the shortfall to jargon rather than
    dropping the record.
    """
    items = payload.get(key)
    if items is None:
        return [], f"the reply had no `{key}` list"
    if not isinstance(items, list):
        return [], f"`{key}` is not a list"
    seen, out = set(), []
    for item in items:
        if not isinstance(item, dict):
            return [], f"`{key}` contained something that is not an object"
        unit_id = str(item.get("unit", "")).strip()
        unit_id = re.sub(r"^-*\s*(?:END\s+)?PASSAGE\s+", "", unit_id, flags=re.I)
        unit_id = unit_id.strip("- ").strip()
        if unit_id not in offered:
            return [], (f"`unit` was {unit_id!r}, which is not one of the passage ids "
                        f"({', '.join(sorted(offered))})")
        if unit_id in seen:
            return [], f"passage {unit_id} was answered twice"
        seen.add(unit_id)
        out.append({**item, "unit": unit_id})
    return out[:count], ""


_STOPWORDS = {
    "the", "a", "an", "and", "or", "not", "of", "to", "in", "on", "for", "with",
    "must", "shall", "should", "that", "this", "then", "when", "where", "which",
    "each", "every", "all", "any", "its", "is", "are", "be", "by", "as", "at",
    "after", "before", "into", "from", "same", "value", "values", "procedure",
    "table", "column", "row", "rows", "record", "records",
}


def content_words(text: str) -> set[str]:
    """The words that carry a statement's content, for overlap checks.

    Deliberately loose: this backs the reasoning probe, which asks whether a derivation
    *lands on the same operations* as the removed steps, not whether it quotes them.
    """
    return {word.group(0).lower() for word in _WORD.finditer(text)
            if len(word.group(0)) > 3 and word.group(0).lower() not in _STOPWORDS}


def parse_items(payload, key: str, wanted: set[str]) -> tuple[list[dict], str]:
    """The reply's per-unit list, checked for shape before anything is applied."""
    items = payload.get(key)
    if not isinstance(items, list) or not items:
        return [], f"the reply had no `{key}` list"
    seen, out = set(), []
    for item in items:
        if not isinstance(item, dict):
            return [], f"`{key}` contained something that is not an object"
        # "PASSAGE U1" for "U1" is the model quoting the header it was shown.  This is
        # tolerance for how a reply is *written*, which is a different thing from
        # tolerance for how a document is structured: the id it names is unambiguous.
        unit_id = str(item.get("unit", "")).strip()
        unit_id = re.sub(r"^-*\s*(?:END\s+)?PASSAGE\s+", "", unit_id, flags=re.I)
        unit_id = unit_id.strip("- ").strip()
        if unit_id not in wanted:
            return [], (f"`unit` was {unit_id!r}, which is not one of the passage ids "
                        f"({', '.join(sorted(wanted))})")
        if unit_id in seen:
            return [], f"passage {unit_id} was answered twice"
        seen.add(unit_id)
        out.append({**item, "unit": unit_id})
    missing = wanted - seen
    if missing:
        return [], f"no entry for passage(s): {', '.join(sorted(missing))}"
    return out, ""


def flat(text: str) -> str:
    return " ".join(str(text).split()).lower()


def restates(claim: str, text: str, *, coverage: float = 0.6, floor: int = 2) -> bool:
    """Does `text` express `claim` -- in substance, not verbatim?

    The commonsense and reasoning operators each hand back two prose fields: the thing
    being assumed (`concept` / `invariant`) and the rewritten passage that is supposed to
    assume it.  Checking that relationship by substring is the mistake implementation
    13.4 already diagnosed once -- *"checks that demanded the model's prose be a substring
    of other prose"* -- and it was diagnosed for the contradiction operator only, because
    these two were written afterwards.  Measured on the delivered corpus it cost **43 of
    reasoning's 65 failures**: the model states an invariant in one field and rewrites it
    with a different connective in the other, which is the same claim and a different
    string.

    What is decidable is whether the claim's content words are there.  The thresholds are
    `requirements.covers_of`'s -- 0.6 containment, intersection of at least two -- rather
    than new ones, because that function answers the same question about the same kind of
    prose.  A claim with fewer content words than the floor is held to what it has.
    """
    words = content_words(claim)
    if not words:
        return flat(claim) in flat(text)
    shared = words & content_words(text)
    return (len(shared) >= min(floor, len(words))
            and len(shared) / len(words) >= coverage)


def compressed(original: str, replacement: str, carried: set[str]) -> bool:
    """Did the rewrite actually take something away?

    The two cases are not symmetric, and collapsing them is wrong in both directions.

    **A passage that states values must lose one.** That is the whole of the evidence
    there, and no amount of rewording substitutes for it: "each billing month counts 30
    days" becoming "prorate over 30 days per the standard billing month" has moved every
    word around and compressed nothing, because 30 is still on the page.

    **A passage that states none has no value to lose**, and this is where the old test
    was wrong. A value-less convention -- SQL comparison semantics, LIKE matching,
    natural result order -- is compressed by replacing the concrete wording with the
    convention's name, and that is routinely *longer*: "is strictly less than" becomes
    "uses the strict less-than comparison". So the evidence there is that the concrete
    wording is gone, with length as a second chance rather than the only one.
    """
    if carried:
        return any(value not in replacement for value in carried)
    return (bool(content_words(original) - content_words(replacement))
            or len(replacement) < len(original))


def compressed_against(original: str, replacement: str, removed: str) -> bool:
    """Did the rewrite remove **this particular** statement, not merely something?

    `compressed` asks whether the passage lost anything at all, and for a passage that
    *is* one value -- a catalogue row, a slot entry -- that is the same question.  For a
    sentence of running prose it is not, and using it there is a category error that
    costs the commonsense operator most of its yield: a B1 ticket sentence carries
    several project-specific literals (`'DEFAULT'`, 200, 15) alongside the convention
    being compressed, so a rewrite that correctly replaces "greater than, not including
    the boundary" with "strictly greater than" keeps every one of those literals and is
    rejected for it.  Measured on b1, that was 10 of 13 commonsense failures.

    The thing that had to leave is the convention, and the operator already knows exactly
    what that was: `removed` is the answer it recorded, the fact a reader would have to
    ask for.  So the question is whether *its* substance is still on the page.

    The two branches of `compressed` survive, scoped to the convention: where the
    convention **has** a value the value must go, and no amount of rewording around it
    counts; where it has none, what must go is the wording that spelled it out.
    """
    stated = {value for value in literals(removed) if value in original}
    if stated:
        return bool({value for value in stated if value not in replacement})
    words = content_words(removed) & content_words(original)
    return bool(words - content_words(replacement))
