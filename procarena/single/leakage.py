"""What the gold touches, and which of those names could only have come from the database.

Two things live here, and the second is the one this stage turns on.

`inventory` is the coverage inventory A2 has always used -- tables, columns, parameters,
literals, numbers and operations extracted from `modified_plsql`.  It moved here because
every recipe now needs it, not just A2.

`schema_words` splits that inventory into the part a request may say out loud and the part
it may not.  The line is **not** "is it in the schema" but "could this spelling have come
from anywhere else":

* `Restaurant_Type`, `ResTypeDescription`, `player_coach`, `team_short_name`,
  `Home_city`, `If_full_time` -- nobody writes these by accident.  Seeing one in a request
  means the writer read the schema out rather than describing the business.
* `Student`, `Rating`, `Age`, `Votes`, `Points` -- ordinary nouns.  A request is *supposed*
  to say "the student's age"; that is the business vocabulary the solver then has to map
  onto the database.  Gating these would make natural prose impossible, and would gate the
  very thing the new rules ask for.

So only *distinctive* spellings are gated: an underscore, an internal capital or a digit,
and at least three characters.  The length floor keeps a column called `ID` from banning
the word "id" from every sentence.

Values are deliberately **not** here.  A threshold or a text literal cannot be recovered
from the database -- the corpus golds are synthetic, so `Rating - 15 WHERE Rating > 200`
follows from no business intent whatsoever -- and dropping one makes the task unsolvable
rather than harder.  Keeping values while dropping names is the whole of the policy.
"""

from __future__ import annotations

import re

from ..common.plsql import strip_noise
from .carve import parameters

_VERBS = {
    "update": ("update", "set ", "overwrit", "modif", "chang"),
    "delete": ("delete", "remov", "purg", "drop"),
    "insert": ("insert", "add", "creat", "new row"),
}

MIN_LENGTH = 3
_DISTINCTIVE = re.compile(r"_|\d|(?<=.)[A-Z]")


def distinctive(name: str) -> bool:
    """Could this spelling only have come from the database?"""
    return len(name) >= MIN_LENGTH and bool(_DISTINCTIVE.search(name))


def inventory(base) -> dict:
    """What the gold touches, in the shape of the corpus's own `documentation_coverage`."""
    sql = base.modified_plsql
    clean = strip_noise(sql)
    lowered = clean.lower()

    tables, columns = [], []
    for item in (base.record.get("schema") or {}).get("schema_items") or []:
        name = str(item.get("table_name") or "")
        if name and re.search(rf"\b{re.escape(name.lower())}\b", lowered):
            tables.append(name)
            for column in item.get("column_names") or []:
                column = str(column)
                if column and re.search(rf"\b{re.escape(column.lower())}\b", lowered):
                    columns.append(column)

    literals = sorted({match.group(0)[1:-1]
                       for match in re.finditer(r"'(?:''|[^'])*'", sql)
                       if len(match.group(0)) > 2})
    numbers = sorted({match.group(0)
                      for match in re.finditer(r"(?<![\w.])\d+(?![\w.])", clean)},
                     key=lambda value: (len(value), value))

    operations = []
    for verb, pattern in (("update", r"UPDATE\s+\"?(\w+)\"?"),
                          ("delete", r"DELETE\s+FROM\s+\"?(\w+)\"?"),
                          ("insert", r"INSERT\s+INTO\s+\"?(\w+)\"?")):
        for match in re.finditer(pattern, clean, re.I):
            operations.append(f"{verb}:{match.group(1)}")

    return {"parameters": parameters(sql), "tables": sorted(set(tables)),
            "columns": sorted(set(columns)), "literals": literals,
            "numbers": numbers, "operations": sorted(set(operations))}


def schema_words(items: dict) -> list[str]:
    """The spellings a request must not contain, from an `inventory`."""
    names = set(items["tables"]) | set(items["columns"]) | set(items["parameters"])
    return sorted({name for name in names if distinctive(name)}, key=str.lower)


def leaks(text: str, words: list[str]) -> list[str]:
    """Which of `words` the text actually names, whole-word and case-insensitively."""
    found = []
    for word in words:
        if re.search(rf"(?<![\w]){re.escape(word)}(?![\w])", text, re.I):
            found.append(word)
    return found
