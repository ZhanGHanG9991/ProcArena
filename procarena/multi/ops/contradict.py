"""P3 -- contradiction injection.

Duplicates a fact and corrupts the copy, so the solver is holding two statements that
cannot both be true.  The skill under test is **conflict detection**.

Two things make this well-defined rather than a matter of taste, and both come from
design 1:

* **The fact stays visible.**  Removing one side turns a contradiction back into a mask.
  A contradiction is always *two* visible statements, exactly one of which is true of the
  gold.
* **The injected side is always the false one.**  Truth is `gold_plsql`, so the operator
  takes a fact that is true of the gold, restates it somewhere else, and corrupts the
  restatement.  The perturber never has to decide what the right answer is -- the right
  answer is the answer that was already there.

Runs last, so it contradicts something that survived masking.  z never exceeds 1: two
contradictions make the pass rate multiplicative in a way that says more about luck than
about conflict detection (design 10.2).
"""

from __future__ import annotations

import re

from ...common.ask import ask
from ...common.edits import Edit
from ...common.plsql import strip_noise
from .. import prompts
from ..oracle import Entry
from ..surfaces import Loaded
from . import Ctx, Fence, Result
from .common import insertion_at, select_spread, text_of

_LITERAL_LOOKING = re.compile(r"^['`]?[-+]?\d+(?:\.\d+)?['`]?$|^'[^']*'$|^`[^`]*`$")


def run(surfaces: Loaded, units: dict, count: int, fence: Fence, profile,
        ctx: Ctx) -> Result:
    if count <= 0:
        return Result()

    source_name = profile.contradiction_surface or profile.surfaces[0]
    if source_name not in surfaces:
        return Result.drop("no_surface", f"{source_name} is not among the materials")
    source = surfaces[source_name]

    site = profile.sites
    if site.surface not in surfaces:
        return Result.drop("no_surface",
                           f"{site.surface} is not among this task's materials")
    target = surfaces[site.surface]

    candidates = fence.contradictable(
        [unit for unit in units.get(source_name, [])
         if unit.kind in profile.contradiction_kinds])
    chosen = select_spread(candidates, count)
    if len(chosen) < count:
        return Result.drop("surface_too_small",
                           f"{len(candidates)} contradictable unit(s) for z={count}")

    edits, entries = [], []
    for unit in chosen:
        where = site.locate(surfaces, units, unit)
        if where is None:
            return Result.drop("contradiction_one_sided",
                               f"no site could be found in {site.surface}")
        replacing = site.mode == "replace"
        target_text = target.text[where.start:where.end] if replacing else ""

        if replacing:
            prompt = prompts.CONTRADICT_REPLACE.format(
                register=profile.register,
                surface=prompts.surface_block(source.name, source.text),
                passages=prompts.passages([("U1", unit.text(source))]),
                place=site.place,
                target=prompts.passages([("SITE", target_text)]),
                notes=profile.notes, feedback=ctx.feedback, JSON=prompts._JSON)
        else:
            prompt = prompts.CONTRADICT.format(
                register=profile.register,
                surface=prompts.surface_block(source.name, source.text),
                passages=prompts.passages([("U1", unit.text(source))]),
                place=site.place, notes=profile.notes, feedback=ctx.feedback,
                JSON=prompts._JSON)
        parsed = ask(ctx.client, ctx.journal, prompt,
                     ("statement", "true_value", "false_value", "key", "answer"),
                     stage="p3", label=f"p3.{profile.scenario}.contradict",
                     effort=ctx.config.p3_effort, unit=unit.id)

        statement = text_of(parsed.data.get("statement")).strip()
        true_value = text_of(parsed.data.get("true_value")).strip()
        false_value = text_of(parsed.data.get("false_value")).strip()
        answer = text_of(parsed.data.get("answer")).strip()
        if not statement or not answer:
            return Result.drop("contradiction_one_sided",
                               "the reply carried no statement or no adjudication")
        if not true_value or not false_value:
            return Result.drop("contradiction_matches_gold",
                               "the reply did not name the value it changed")
        if _flat(true_value) == _flat(false_value):
            return Result.drop("contradiction_matches_gold",
                               f"the two sides state the same value {true_value!r}, so "
                               f"there is nothing to resolve")
        if not replacing and (statement.rstrip().endswith(":") or len(statement) < 20):
            return Result.drop(
                "contradiction_one_sided",
                "the statement is a fragment or a heading, not a claim a reader can weigh "
                "against the passage")
        if not replacing and _flat(statement) in _flat(target.text):
            return Result.drop("contradiction_one_sided",
                               "the statement is already in the document, so it restates "
                               "rather than contradicts")

        # The checks below are the ones that can actually be decided, and they are decided
        # on *literals*.  A model asked for the value it changed answers "15" when the
        # fact is a number and "strictly greater than" when the fact is a comparison; the
        # first can be looked up in the gold and the second cannot, and demanding that
        # both be findable substrings of the prose around them was rejecting good
        # contradictions for being well written.  Where a value is not a literal, the two
        # sides differing and the adjudication naming the truthful one is the whole of
        # what this stage can honestly assert -- and design 5.2's `required` claim rests
        # on the literal case, which is checked exactly.
        if _literal(false_value):
            gold = strip_noise(ctx.task.gold_plsql)
            bare = false_value.strip("'`\"")
            if re.search(rf"(?<![\w.]){re.escape(bare)}(?![\w.])", gold):
                return Result.drop(
                    "contradiction_matches_gold",
                    f"the injected value {false_value!r} does occur in the procedure, so "
                    f"the statement may be true")
            if _flat(bare) not in _flat(statement):
                return Result.drop(
                    "contradiction_one_sided",
                    f"the statement does not actually say {false_value!r}")
        if _literal(true_value) and _flat(true_value.strip("'`\"")) not in _flat(source.text):
            return Result.drop(
                "contradiction_matches_gold",
                f"the reply says the passage states {true_value!r}, but that value is "
                f"nowhere in the document -- name the value the passage actually gives")
        for term in fence.terms:
            if term.lower() in statement.lower() and \
                    term.lower() not in source.text.lower():
                return Result.drop("contradiction_one_sided",
                                   f"the injected statement is the only occurrence of "
                                   f"the coined term {term!r}")

        if replacing:
            text = site.render(statement, target, where.start)
            edit = Edit(start=where.start, end=where.end, original=target_text,
                        replacement=text, surface=target.name)
            span = [where.start, where.end]
        else:
            text = site.render(statement, target, where)
            edit = insertion_at(target, where, text)
            span = [where, where]
        if not target.accepts(edit):
            return Result.drop("frozen_artifact_modified",
                               f"the contradiction site in {target.name} is outside the "
                               f"region this surface allows to be edited")
        edits.append(edit)
        entries.append(Entry(
            id="", op="contradiction",
            key=str(parsed.data.get("key")
                    or f"which value is right for {unit.label}?").strip(),
            aliases=[str(alias).strip()
                     for alias in (parsed.data.get("aliases") or [])
                     if str(alias).strip()],
            answer=answer,
            anchor={"file": target.name, "section": site.label or site.place[:60],
                    "stage": "contradiction", "span": span},
            restores={"text": target_text, "inserted": text, "unit": unit.id,
                      "mode": site.mode},
            sides=[{"where": f"{source.name}: {unit.label}",
                    "text": unit.text(source), "value": true_value},
                   {"where": f"{target.name}: {site.label or 'the injected statement'}",
                    "text": statement, "value": false_value}],
            # C1 rewrites the very passage that states the fact, so the truthful side is
            # what survives *inside* the rewrite -- the `value =` field -- rather than the
            # passage as it was.  P4 is told which to look for.
            truthful_survives=not (replacing and where.start <= unit.span.start
                                   and unit.span.end <= where.end),
            truthful_side=f"{source.name}: {unit.label}"))

    return Result(edits=edits, entries=entries)


def verify(artifacts: dict, entries, task) -> str:
    """Design 4's P4 postcondition for C: **both sides are present, and they differ.**

    Removing one side turns a contradiction back into a mask, so this is the check that
    keeps the two operators from silently becoming each other.  The truthful side is
    normally the passage the fact was taken from, still standing untouched; where the
    contradiction was written *into* that passage -- C1 rewrites a constant's description
    so it disagrees with its own `value =` field -- what survives is the value, and that
    is what is looked for instead.
    """
    for entry in entries:
        if entry.op != "contradiction":
            continue
        injected = _flat(entry.restores.get("inserted", ""))
        target = entry.sides[1]["where"].split(":")[0] if len(entry.sides) > 1 else ""
        if injected and injected not in _flat(artifacts.get(target, "")):
            return f"{entry.id}: the injected statement is not present in {target}"

        truthful = entry.sides[0]
        name = truthful["where"].split(":")[0]
        text = _flat(artifacts.get(name, ""))
        wanted = (_flat(truthful.get("text", "")) if entry.truthful_survives
                  else _flat(str(truthful.get("value", "")).strip("'`")))
        if wanted and wanted not in text:
            return (f"{entry.id}: the truthful side is no longer readable in {name}, so "
                    f"this is a mask and not a contradiction")
        if _flat(str(truthful.get("value", ""))) == _flat(str(
                entry.sides[1].get("value", ""))):
            return f"{entry.id}: both sides state the same value"
    return ""


def _flat(text: str) -> str:
    return " ".join(str(text).split()).lower()


def _literal(value: str) -> bool:
    """Is this a value a machine can look for, or a description of one?"""
    stripped = value.strip()
    return bool(_LITERAL_LOOKING.match(stripped)) or (
        len(stripped) <= 32 and " " not in stripped.strip("'`\"")
        and any(char.isalnum() for char in stripped))
