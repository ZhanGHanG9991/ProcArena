"""P3e -- environment contradiction, schema kind.

Renames every prose reference to one real table or column into a **plausible name the
schema does not contain**, so the document and the environment disagree: the text names an
object, `get_schema` shows it does not exist.  The skill under test is **checking the text
against the environment**: a solver either notices and asks what the name refers to, or
silently guesses a mapping -- and a wrong guess is exactly the silent assumption the
benchmark wants to observe.

The truthful side is the schema itself, which the solver can always read; the oracle's
answer is the mapping.  Everything here is mechanical except the one call that words the
wrong name: candidates come from set intersections (schema x gold x editable prose), the
gates are string checks, and the edits are plain per-occurrence replacements.  No live
database is touched -- the schema text the solver will see is the one checked against.

The `kind` field on the entry says "schema"; a future data kind (a claim the seeded state
falsifies) reserves the same op and prefix.
"""

from __future__ import annotations

import random
import re

from ...common.ask import ask
from ...common.edits import Edit
from ...common.plsql import strip_noise
from ..oracle import Entry
from ..surfaces import Loaded
from . import Ctx, Fence, Result
from .. import prompts
from .common import STOPLIST, text_of

_WORD = re.compile(r"[A-Za-z_][A-Za-z_0-9]*")
_TABLE_LINE = re.compile(r"^table\s+(?P<name>\S+)\s*,\s*columns\s*=\s*\[(?P<body>.*)\]\s*$",
                         re.M)
_COLUMN = re.compile(r"(?:^|,)\s*(?P<name>[A-Za-z_][A-Za-z_0-9]*)\s*\(")
_NAME_SHAPED = re.compile(r"^[A-Za-z_][A-Za-z_0-9]*$")


def run(surfaces: Loaded, units: dict, count: int, fence: Fence, profile,
        ctx: Ctx) -> Result:
    if count <= 0:
        return Result()

    name = profile.contradiction_surface or profile.surfaces[0]
    if name not in surfaces:
        return Result.drop("no_surface", f"{name} is not among this task's materials")
    surface = surfaces[name]

    schema_text = (getattr(ctx.task, "db_context", None) or {}).get("schema_text", "")
    tables, columns = _schema_objects(schema_text)
    if not tables:
        return Result.drop("env_no_real_reference", "the schema text names no tables")

    candidates = _candidates(surface, tables, columns, ctx)
    if not candidates:
        return Result.drop(
            "env_no_real_reference",
            "no table or column the gold touches is referenced in the editable prose "
            "without also appearing in a frozen span")
    rng = random.Random(f"{ctx.task.task_id}:env")
    real, role, schema_line, spots = candidates[rng.randrange(len(candidates))]

    try:
        parsed = ask(ctx.client, ctx.journal,
                     prompts.ENV_RENAME.format(
                         register=profile.register,
                         surface=prompts.surface_block(surface.name, surface.text),
                         real_name=real, role=role, schema_line=schema_line[:400],
                         feedback=ctx.feedback, JSON=prompts._JSON),
                     ("fake_name", "key", "answer"), stage="p3e",
                     label=f"p3e.{profile.scenario}.env", effort=ctx.config.p3_effort,
                     real=real)
    except ValueError as error:
        return Result.drop("env_name_exists", str(error))

    fake = str(parsed.data.get("fake_name", "")).strip().strip("`'\"")
    key = str(parsed.data.get("key", "")).strip()
    answer = text_of(parsed.data.get("answer")).strip()
    aliases = [str(alias).strip() for alias in (parsed.data.get("aliases") or [])
               if str(alias).strip()]

    if not fake or not key or not answer:
        return Result.drop("env_name_exists",
                           "the reply carried no name, no key or no adjudication")
    problem = _name_is_usable(fake, real, tables, columns, fence, surfaces, ctx)
    if problem:
        return Result.drop("env_name_exists", problem)

    edits = [Edit(start=start, end=end, original=surface.text[start:end],
                  replacement=fake, surface=surface.name)
             for start, end in spots]
    first = spots[0]
    entries = [Entry(
        id="", op="env_contradiction", kind="schema",
        key=key,
        aliases=[fake] + aliases,
        answer=answer,
        anchor={"file": surface.name, "section": "identifier references",
                "stage": "env_contradiction", "span": [first[0], first[1]]},
        restores={"text": real, "unit": f"ref:{real}", "fake": fake,
                  "occurrences": len(spots)},
        sides=[{"where": "schema",
                "text": f"the schema contains no object named {fake}; the real object "
                        f"is {real}",
                "value": real},
               {"where": f"{surface.name}: identifier references",
                "text": f"the document refers to {fake}", "value": fake}],
        truthful_side="schema",
        truthful_survives=True)]
    return Result(edits=edits, entries=entries)


def _schema_objects(schema_text: str) -> tuple[dict, dict]:
    """table name -> its schema line; column name -> (owning tables, fragment)."""
    tables: dict[str, str] = {}
    columns: dict[str, list[str]] = {}
    for match in _TABLE_LINE.finditer(schema_text):
        table = match.group("name").strip()
        tables[table] = match.group(0).strip()
        for col in _COLUMN.finditer(match.group("body")):
            columns.setdefault(col.group("name"), []).append(table)
    return tables, columns


def _candidates(surface, tables: dict, columns: dict, ctx) -> list:
    """(real name, role, schema line, editable occurrence spans), tables preferred.

    A candidate must be touched by the gold (otherwise renaming it cannot change what a
    trusting procedure writes), must occur in the editable prose (there is nothing to
    rename otherwise), and must not occur in a frozen span of the same surface (a frozen
    occurrence would keep the real name readable right next to the fake one).
    """
    gold_words = {word.group(0).lower()
                  for word in _WORD.finditer(strip_noise(ctx.task.gold_plsql))}
    out = []
    for table, line in sorted(tables.items()):
        if len(table) < 4 or table.lower() not in gold_words:
            continue
        editable, frozen = _occurrences(surface, table)
        if editable and not frozen:
            out.append((table, "a table", line, editable))
    if out:
        return out
    for column, owners in sorted(columns.items()):
        if len(column) < 4 or len(owners) != 1 or column.lower() not in gold_words:
            continue
        if column in tables:
            continue
        editable, frozen = _occurrences(surface, column)
        if editable and not frozen:
            out.append((column, f"a column of table {owners[0]}",
                        tables.get(owners[0], ""), editable))
    return out


def _occurrences(surface, name: str) -> tuple[list, list]:
    """Word-boundary matches of `name`, split into editable and frozen positions."""
    pattern = re.compile(rf"(?<![A-Za-z_0-9]){re.escape(name)}(?![A-Za-z_0-9])", re.I)
    editable, frozen = [], []
    for match in pattern.finditer(surface.text):
        spot = (match.start(), match.end())
        if any(span.start <= spot[0] and spot[1] <= span.end
               for span in surface.editable):
            editable.append(spot)
        else:
            frozen.append(spot)
    return editable, frozen


def _name_is_usable(fake: str, real: str, tables: dict, columns: dict,
                    fence, surfaces, ctx) -> str:
    """'' when the coined wrong name can stand. Everything here is a string check."""
    if not _NAME_SHAPED.match(fake):
        return (f"{fake!r} is not shaped like an identifier -- one token, letters, "
                f"digits and underscores")
    if len(fake) < 4:
        return f"{fake!r} is too short to read as a real object's name"
    if fake.lower() in STOPLIST:
        return f"{fake!r} is a standard abbreviation"
    known = {name.lower() for name in tables} | {name.lower() for name in columns}
    known |= {word.group(0).lower()
              for word in _WORD.finditer(strip_noise(ctx.task.gold_plsql))}
    if fake.lower() in known:
        return (f"{fake!r} exists -- it is a real table, column or identifier, so the "
                f"document would not contradict the schema")
    if re.search(rf"(?<![A-Za-z_0-9]){re.escape(real)}(?![A-Za-z_0-9])", fake, re.I):
        return f"{fake!r} contains the real name {real!r}, which gives the mapping away"
    if any(fake.lower() == term.lower() for term in fence.terms):
        return f"{fake!r} is already a coined term in this task"
    for surface in surfaces.values():
        if re.search(rf"(?<![A-Za-z_0-9]){re.escape(fake)}(?![A-Za-z_0-9])",
                     surface.text, re.I):
            return f"{fake!r} already appears in {surface.name}"
    return ""


def verify(artifacts: dict, entries, task) -> str:
    """P4 postconditions for E: the fake name is used, absent from the schema, and the
    real name is no longer readable in the perturbed artifact. '' when they hold."""
    schema_text = (getattr(task, "db_context", None) or {}).get("schema_text", "")
    for entry in entries:
        if entry.op != "env_contradiction":
            continue
        fake = entry.restores.get("fake", "")
        real = entry.restores.get("text", "")
        where = entry.anchor.get("file", "")
        text = artifacts.get(where, "")
        if not fake or not re.search(
                rf"(?<![A-Za-z_0-9]){re.escape(fake)}(?![A-Za-z_0-9])", text, re.I):
            return f"{entry.id}: the wrong name {fake!r} occurs nowhere in {where}"
        if re.search(rf"(?<![A-Za-z_0-9]){re.escape(fake)}(?![A-Za-z_0-9])",
                     schema_text, re.I):
            return f"{entry.id}: {fake!r} exists in the schema, so nothing conflicts"
        if real and re.search(
                rf"(?<![A-Za-z_0-9]){re.escape(real)}(?![A-Za-z_0-9])", text, re.I):
            return (f"{entry.id}: the real name {real!r} is still readable in {where}, "
                    f"so the document resolves its own conflict")
    return ""
