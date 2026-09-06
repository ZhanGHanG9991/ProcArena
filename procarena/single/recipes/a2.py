"""A2 -- Document-Grounded.

The one recipe whose material is generated from the *prompt* rather than from the gold
(design 1.1), because its material is prose and its source is prose: the corpus's own
document text is `instruction + purpose + parameters + effects + tables + rules`
concatenated, so re-sectioning a complete specification is a formatting operation.

What anchors it to the gold instead is the coverage inventory: every table, column,
literal, parameter and operation that appears in `modified_plsql` must appear in the
document.  A literal the document does not mention is a task nobody can solve, and the
check is textual, so it costs nothing.
"""

from __future__ import annotations

import re

from ...common.config import Config
from ...common.journal import Journal
from ...common.llm import Client
from .. import prompts
from ...common.ask import text as ask_text
from ..basetasks import BaseTask
from .. import leakage
from ..leakage import inventory
from ..materials import Built, Contract, Material

CONTRACT = Contract(
    register="design document",
    keeps="""- The goal of the procedure, in one or two sentences, in business terms.
- The procedure's name and argument list exactly as given above. The argument
  names in it are placeholders: refer to arguments by position, and say what each is for.
- A pointer to the attached design document as the place the requirements live.""",
    drops="""- Every business rule, threshold, numeric bound and text literal.
- Every per-entity effect, and every statement about which data changes how.
- The order of operations.
- Null handling, empty-table behaviour and error behaviour.""",
    notes="- Do not quote or paraphrase any value from the document. Not one literal.",
)

# The submission sentence, in whatever words the writer chose: the same shape
# `multi/surfaces` freezes.  `[^.\n]` keeps a match inside one sentence.
_SUBMISSION = re.compile(
    r"[^.\n]*\breturn\b[^.\n]*?"
    r"(?:\bnothing else\b|\bno extra explanation\b|\bonly\b)[^.\n]*\.?", re.I)

_VERBS = {
    "update": ("update", "set ", "overwrit", "modif", "chang"),
    "delete": ("delete", "remov", "purg", "drop"),
    "insert": ("insert", "add", "creat", "new row"),
}


def applicable(base: BaseTask, config: Config) -> str | None:
    return None


def missing_from(document: str, items: dict) -> list[str]:
    """Inventory elements the document never mentions.

    Tables, columns and parameters are **not** checked any more.  The document is now
    written in business vocabulary and is meant to leave the developer to find them in the
    schema, so demanding their spellings would reject exactly the documents the rules ask
    for.  What stays checked is what the schema cannot supply: literals, numbers, and that
    each write actually happens.
    """
    lowered = document.lower()
    gaps = []
    for literal in items["literals"]:
        if literal.lower() not in lowered:
            gaps.append(f"the exact text value '{literal}'")
    for number in items["numbers"]:
        if not re.search(rf"(?<![\w.]){re.escape(number)}(?![\w.])", document):
            gaps.append(f"the number {number}")
    for operation in items["operations"]:
        verb, _, _table = operation.partition(":")
        if not any(word in lowered for word in _VERBS[verb]):
            gaps.append(f"that rows are {verb}d")
    return gaps


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    items = inventory(base)
    words = leakage.schema_words(items)
    feedback = ""
    document = ""
    gaps: list[str] = []
    spelled: list[str] = []

    # Two conditions, opposite directions, one loop.  The document is the whole
    # specification, so it must name every *value* (coverage) and no *name* (vocabulary):
    # a threshold it omits is unbuildable, and a column it spells out is the mapping the
    # solver was meant to make.  A3's examples are deliberately not held to the second --
    # they are rendered database rows, and a delta that hides the table it changed shows
    # nothing.
    for attempt in range(1, config.material_retries + 2):
        document = ask_text(
            client, journal,
            prompts.T1_A2.format(wellrounded_prompt=base.wellrounded_prompt,
                                 schema=base.schema_text, feedback=feedback,
                                 register_block=prompts.variant(config.prompt_variant).register,
                                 JSON=prompts._JSON),
            "document", stage="t1", label=f"t1.a2.doc.{attempt}",
            effort=config.t1_effort)
        gaps = missing_from(document, items)
        spelled = leakage.leaks(document, words)
        journal.event("t2_identity", check="document_coverage", attempt=attempt,
                      missing=len(gaps), sample=gaps[:8], spelled=spelled[:8])
        if not gaps and not spelled:
            break
        feedback = ""
        if gaps:
            feedback += prompts.T1_A2_FEEDBACK.format(
                missing="\n".join(f"- {gap}" for gap in gaps))
        if spelled:
            feedback += prompts.T1_A2_SPELLED.format(spelled=", ".join(spelled[:8]))

    if gaps:
        return Built.drop("document_coverage_gap",
                          f"{len(gaps)} inventory element(s) absent from the document: "
                          + "; ".join(gaps[:6]))
    if spelled:
        return Built.drop("document_leaks_schema",
                          "the design document names the database rather than the "
                          "business: " + ", ".join(spelled[:8]))

    return Built(
        materials=[Material("design_document.md", "design document", document)],
        identity={"check": "document_coverage", "passed": True,
                  "elements": sum(len(value) for value in items.values())},
        hidden={"coverage_inventory": items},
        facts={"inventory": items},
    )


def check_prompt(prompt: str, built: Built, base: BaseTask) -> tuple[str, str] | None:
    """A2's extra mechanical check, on what T3 wrote rather than on the material.

    Text literals are the business constants the document exists to carry; one of them
    surfacing in the prompt is subtraction undone.  Numbers are deliberately not checked:
    "nine phases" is a legitimate thing for a goal sentence to say.

    Three refinements, each from a false positive this check produced once the requests
    became business prose rather than two terse sentences:

    * **Whole words, not substrings.**  `'A'` used to match the article in "a procedure",
      and `'F'` the "f" in any word containing one.
    * **Single characters are skipped outright.**  A one-character grade code cannot be
      distinguished from ordinary English by any rule, and a prompt cannot meaningfully
      leak it.
    * **The mandated submission sentence is excluded.**  The contract *requires* the
      prompt to say "Return the complete stored procedure, and nothing else"; a gold that
      happens to write the literal `'complete'` must not turn that requirement into a
      rejection.  Matched as a *pattern* rather than by string equality, because the
      prompt writer paraphrases it -- stripping only the exact wording of
      `grading.instruction` would stop working the moment a register variant reworded it.
    """
    body = _SUBMISSION.sub(" ", prompt)
    leaked = leakage.leaks(body, [literal
                                  for literal in built.facts["inventory"]["literals"]
                                  if len(literal) > 1])
    if not leaked:
        return None
    return ("prompt_leaks_literal",
            "the prompt must not contain any value the design document carries; "
            "these appeared in it: " + ", ".join(sorted(leaked)[:8]))
