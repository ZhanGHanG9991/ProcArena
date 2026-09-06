"""Every prompt the single-turn builder sends, and nothing else.

Two constraints run through all of them and are worth stating once:

* **The materials are built from the gold, not from the prompt** (design 1.1), so every
  T1 template below is shown `modified_plsql`.  A2 is the single exception the design
  names, and its template is shown the well-rounded prompt instead.
* **T3 subtracts.**  The prompt writer is shown the finished materials precisely so it
  knows what it must stop saying; a detail that lives in a file appears in the prompt
  zero times.  That is enforced in the template, because there is no gate behind it.
"""

from __future__ import annotations

# Re-exported: the recipes reach the dialect names through this module, so every
# prompt in this stage is formatted from one import.
from ..common.dialect import DIALECT_NAMES, DIALECT_NOTES  # noqa: F401

_JSON = """Reply with a single JSON object and nothing else -- no prose before or after, \
no markdown fence around it."""


# --- The register every request is written in ----------------------------------------
#
# Four rules and one worked example, and the example is three-way on purpose.  A rule that
# only says "do not name the database" pushes a writer toward ever-shorter requests until
# nothing is left to build from, so the same block has to show the floor as well as the
# ceiling.  The domain is invented: `Kiln_Batch` and `Glaze_Log` appear in none of the 211
# corpus databases, because a writer handed a familiar schema copies out of it.

REGISTER = """
# How to word it

- **Say what must be true afterwards, not which statements to write.** No formulas, no \
joins, no statement order -- unless the order of two effects changes the final data, in \
which case say so and say why, because that is then a fact about the required behaviour.

- **Name things the way the business does, not the way the database does.** Never write a \
table or a column as it is spelled in the schema, and never a parameter name. "the \
student's age", not `Student.Age`; "the first argument", not `para_StuID`. The developer \
has the database in front of them and is expected to find them.

- **Every value stays.** Thresholds, numbers, text values, and the conditions that decide \
which rows are affected are not implementation detail: nothing in the database reveals \
them, so state each one exactly. Reproduce text in the casing it must be written in, and \
numbers as digits. A value you leave out is a change the developer cannot make.

- **Unambiguous beats short.** Before you finish, read what you wrote back against the \
schema alone, as if you had never seen the original. Could anything you asked for point \
at more than one table or column there? If two tables both hold something a reader would \
call an age, or the schema offers two things that could be "the description", name the \
entity it belongs to until exactly one reading survives. Adding a clause to close an \
ambiguity is always right; dropping one to save words never is.

# What that looks like

This example is about **how to word things** -- not about what your document should \
contain. Follow the structure your own instructions give you; borrow only the register.

Schema for the example:

    table Kiln_Batch , columns = [ BatchID , Firing_Temp , Status ]
    table Glaze_Log  , columns = [ LogID , BatchID , Coats_Applied , Status ]

**Too much.** It spells the database out, so there is nothing left to work out:

> In the branch where para_BatchID is less than 5, add an update that sets the Kiln_Batch \
> table's Status column to 'HELD' for every Kiln_Batch row whose BatchID is less than \
> para_BatchID, then add an update that increases the Glaze_Log table's Coats_Applied \
> column by 2 for every Glaze_Log row whose BatchID is less than para_BatchID. The \
> existing later delete must remain unchanged.

**Too little, and just as wrong.** Nobody can build this -- the threshold, the value and \
the amount are gone, and both tables have a status:

> Hold back the early batches and touch up their glazing.

**Right:**

> When the first argument is below 5, every batch numbered below it has its status -- the \
> batch's own, not the glaze log's -- set to HELD, and each of that batch's glaze entries \
> gains 2 more coats.

What each choice did:

* "the first argument" instead of `para_BatchID`; "every batch numbered below it" instead \
of `BatchID < para_BatchID` -- the predicate survives, the spelling does not.
* `5`, `HELD` and `2` are reproduced exactly: text in its own casing, numbers as digits. \
Nothing in the database reveals them.
* "the batch's own, not the glaze log's" is there because both tables have a status -- \
without it the sentence has two readings. This is the clause you always add.
* "The existing later delete must remain unchanged" is gone: the developer has the \
procedure and can read it.

**Ordering, when it is load-bearing.** Not "before the existing update that clears the \
status" (an instruction about where to type), but "this has to take effect before the \
existing status clear-out, which would otherwise change which batches still match". \
Mention order only when it changes the final data, and say why.
"""

# The length target is **not** part of the register, and putting it there was a mistake
# worth recording: injected into `T1_A2` it told a writer whose job is to carry an entire
# specification to aim for a few hundred characters, and A2 started dropping records with
# `document_coverage_gap` on values the document simply no longer had room for.  A request
# should be short; a design document should be complete.  So only T3 appends this.
BUDGET = """
- Aim for about {budget} characters. This is a target and nothing more: rule 4 above \
outranks it, so go over it rather than leave a reading open.
"""


# --- Prompt variants -----------------------------------------------------------------
#
# Several wordings have to exist at once, because the experiment that decides between them
# runs them side by side in separate processes against separate instances.  A module-level
# constant cannot do that, so the register is *composed* here from one shared body plus a
# swappable tone, and selected at run time by `--prompt-variant`.
#
# Two axes, deliberately orthogonal:
#
#   tone        how tersely / how colloquially the facts are stated.  Nothing is removed;
#               the reader simply has to do more interpretation.  This is the axis we
#               expect to degrade *gracefully*, because ambiguity is continuous.
#   information which facts are stated at all.  Measured three times now to be a cliff:
#               a fact is either recoverable from the schema (no effect on EX) or it is
#               not (EX 0).  Kept as a control, not as a hope.
#
# `full` is the default and reproduces the previous behaviour byte for byte.

from dataclasses import dataclass  # noqa: E402

_UNAMBIGUOUS = REGISTER[REGISTER.index("- **Unambiguous beats short.**"):
                        REGISTER.index("# What that looks like")]

TONE_TERSE = """- **Keep it short.** Short sentences. No preamble, no scene-setting, no \
restating what the reader can already see, no hedging. If a clause can go without taking \
a fact with it, it goes.

"""

TONE_COLLOQUIAL = """- **Write it the way you would say it out loud.** This is a note to \
a colleague, not a document. Contractions are fine; so are sentence fragments, and "it" \
or "them" where the last sentence already made the referent obvious. Do not pad it back \
out into formal prose, and do not add a summary of what you just said.

"""

TONE_MESSAGE = """- **Write it as one flowing message, not a document.** No headings, \
no bullet points, no numbered items, no tables -- if you find yourself starting a list, \
put it in a sentence instead. Say it the way you would say it out loud to someone at the \
next desk: contractions, sentence fragments, and "it"/"them" where the last sentence \
already made the referent obvious. Every value still has to be in there somewhere; what \
goes is the scaffolding, not the facts.

"""

# Extra `drops` lines, appended to whatever the scenario's own contract says.
DROP_ARG_GLOSS = """
- What each argument is for. State the name and the argument list and stop; the developer
  has the database and the call sites and can work out which is which."""

DROP_SQL_BOILERPLATE = """
- Standard SQL semantics the developer already knows: that null equals nothing including
  itself, that an empty match changes nothing, that errors propagate unless caught. Say
  none of it."""


@dataclass(frozen=True)
class Variant:
    """One wording of the register, plus whatever it additionally refuses to say."""

    register: str
    drops: str = ""
    budget: int | None = None      # overrides Config.prompt_budget_chars when set


def _tone(*tones: str) -> str:
    """The register with its closing rule replaced by the given tone rules."""
    return REGISTER.replace(_UNAMBIGUOUS, "".join(tones))


VARIANTS: dict[str, Variant] = {
    # the default: unchanged
    "full": Variant(register=REGISTER),
    # tone axis
    "T1": Variant(register=_tone(TONE_TERSE, _UNAMBIGUOUS), budget=350),
    "T2": Variant(register=_tone(TONE_COLLOQUIAL)),
    "T3": Variant(register=_tone(TONE_TERSE, TONE_COLLOQUIAL), budget=350),
    # information axis
    "R1": Variant(register=REGISTER, drops=DROP_ARG_GLOSS),
    # T4 pushes the one axis that worked.  T2 made the *wording* colloquial but left the
    # shape alone, and the scenarios it failed on -- A4's slot dictionary, B1's ticket --
    # are exactly the ones whose specification is a *list*, where a per-item statement
    # stays crisp however casually it is phrased.  T4 forbids the shape as well.
    "T4": Variant(register=_tone(TONE_MESSAGE)),
    # both
    "T2+R1": Variant(register=_tone(TONE_COLLOQUIAL), drops=DROP_ARG_GLOSS),
    "T3+R2": Variant(register=_tone(TONE_TERSE, TONE_COLLOQUIAL), budget=350,
                     drops=DROP_ARG_GLOSS + DROP_SQL_BOILERPLATE),
}


def variant(name: str) -> Variant:
    try:
        return VARIANTS[name]
    except KeyError:
        raise SystemExit(f"unknown --prompt-variant {name!r}; "
                         f"choose one of {', '.join(VARIANTS)}") from None


# --- T3: the prompt writer -----------------------------------------------------------

T3 = """You are the person who wants a piece of work done, writing the request you would \
actually send. A developer will read it, open the database, and write one {dialect} \
stored procedure.

They receive three things: your request, the material files below, and the database \
schema. Yours is one part of that package, not a summary of it.

# What the procedure has to do (for you, not for the developer)

This is the full specification. It is what you are cutting down, and the developer must \
NOT be handed it.

<specification>
{wellrounded_prompt}
</specification>

# The database they will be working against

The developer has this too. It is here so you can check that what you write points at one
thing in it and not two -- never so you can copy names out of it.

<schema>
{schema}
</schema>

# The material files the developer will receive, in full

<materials>
{materials}
</materials>

# What your request must keep

{keeps}

# What your request must NOT contain

{drops}

# Rules

{reference}
- **The interface is fixed, and the names in it are placeholders.** The procedure is \
named `sp` and takes exactly `{signature}`. State that much. Refer to the arguments by \
position -- "the first argument" -- and say what each one is *for* in business terms, \
never what it is called in the code.
- Plain language. No invented terminology, no jargon the specification did not use.
- Write it as {register} -- what a developer would actually be sent -- not as a \
description of an exercise. Do not mention this instruction, the specification, or that \
anything was removed.
- State the output format the developer must return: {submission}.
{notes}{register_block}
{JSON} Use this shape:

{{"prompt": "<the request>"}}"""

# Two forms of rule 1, because A1 has no material files and telling a writer to point at
# an attachment that does not exist produces a request that references a missing file.
REFERENCE = """- **Reference, do not restate.** Point at the material files by name \
("the attached {register}"). Any fact that appears in a material file appears in your \
request **zero times** -- not summarised, not paraphrased, not "as a reminder". Repeating \
it undoes the whole point of attaching the file."""

NO_MATERIALS = """- **There are no attachments.** Everything the developer gets is your \
request and the database, so what you leave out is gone. That makes the third and fourth \
rules below the whole job: keep every value, and keep every reference unambiguous."""


# --- T1: A2, the design document -----------------------------------------------------

T1_A2 = """You are turning a complete requirement into the **detailed design document** \
that an engineering team would work from.

This is a *re-sectioning*, not a rewrite. Every behavioural fact in the requirement must \
land in exactly one section of the document, and you must not introduce any fact the \
requirement does not state. Nothing may be dropped: the document is the only place the \
developer will find any of this.

<requirement>
{wellrounded_prompt}
</requirement>

<schema>
{schema}
</schema>

Use exactly these sections, in this order, as markdown headings:

1. `## 1. Overview` -- what the procedure is for, in a few sentences.
2. `## 2. Interface` -- a markdown table of the parameters: position, type, and what \
that argument means in business terms. **No column for the parameter's name**: the \
developer works from the position, and the name in the source carries a hint they are \
meant to work out.
3. `## 3. Data` -- which business entities the procedure reads and which it writes, in \
prose. Name the entities the way the business does, not the way the database spells them: \
"the restaurant's rating", not `Restaurant.Rating`. The developer has the schema and is \
expected to find the tables and columns themselves.
4. `## 4. Rule catalogue` -- every threshold, constant, literal value and derived value, \
each given a short name. Define them here; refer to them by name in section 5. This \
section must be **one markdown table and nothing else**, with exactly two columns headed \
`Rule name` and `Definition`, one rule per row, the name bold and the definition in the \
second cell:

```
| Rule name | Definition |
| --- | --- |
| **Inactive marker** | The exact text INACTIVE. |
```

   Use no sub-headings and no second table in this section: one rule is one row, and \
every rule referred to in section 5 has a row here.
5. `## 5. Processing specification` -- the steps in order, referring to the rules of \
section 4 **by name** rather than restating their values.
6. `## 6. Edge cases and error behaviour` -- null handling, empty-table behaviour, \
ordering guarantees, what happens on failure.

Distributing a rule's definition (section 4) away from where it is applied (section 5) is \
intended: the reader is expected to join them.
{register_block}{feedback}
{JSON} Use this shape:

{{"document": "<the whole markdown document>"}}"""

T1_A2_SPELLED = """
# The previous attempt named the database

It spelled these out as the schema spells them: {spelled}

Describe them in business terms instead. Every value stays exactly as it was; only the \
names change.
"""

T1_A2_FEEDBACK = """
# Missing on the previous attempt

The document you produced did not mention these, and every one of them is needed for the \
procedure to be writable at all. Put each in the section where it belongs:

{missing}
"""


# --- T1: A3, the demonstration calls -------------------------------------------------

T1_A3_CALLS = """Below is a {dialect} stored procedure. Write {wanted} CALL statements \
that **demonstrate its behaviour** to someone who cannot see the source.

<procedure>
{modified_plsql}
</procedure>

<schema>
{schema}
</schema>

Requirements:
- Each call must be a single statement of the form `{signature_call}`, valid against the \
database `{database}`, and must execute without error.
- Each call is run against a **freshly restored database**, independently of the others. \
They are not a sequence.
- Between them the calls must exercise **different branches** of the procedure and leave \
**different** results. Calls that all take the same path teach nothing.
- Every call must actually change some data.
- These argument tuples are reserved for grading and must NOT be reused, nor trivially \
varied:
{forbidden}
{feedback}
{JSON} Use this shape:

{{"calls": ["CALL sp(...);", "..."]}}"""

T1_A3_FEEDBACK = """
# What was wrong with the previous attempt

{feedback}
"""


# --- T1: A4, the slot dictionary -----------------------------------------------------

T1_A4_SLOTS = """A {dialect} stored procedure has had parts of it removed and replaced \
with numbered slots -- expressions, and in some templates the column an assignment writes \
to. A developer will be given the resulting template and must fill every slot back in. \
Write the **slot dictionary** they work from.

<template>
{template}
</template>

<what each slot actually contains>
{bindings}
</what each slot actually contains>

<the full requirement the procedure implements>
{wellrounded_prompt}
</the full requirement the procedure implements>

<schema>
{schema}
</schema>

The dictionary is the **only** place the developer learns what belongs in a slot, so \
every **value** must be there: thresholds, literals, the amounts things change by. \
Nothing in the database reveals those, so a value you leave out is a slot nobody can fill.

What it must **not** do is write the expression out in words. Say what the slot has to \
*mean* -- "only the rows for the requested type", "one year older" -- not which operator, \
which direction the comparison runs, or how the arithmetic is assembled. Those follow \
from the meaning and from the template around the slot, and working them out is the task.

Two things it must NOT do. It must not print the answer as code: describe each slot in \
words, so the developer still has to write the {dialect} expression themselves. And it \
must not spell out the tables and columns as the schema spells them -- say "the student's \
age", not `Student.Age` -- because finding them is part of the work. Where the schema \
offers two readings of a business phrase, name the entity it belongs to until only one \
survives.

Produce a markdown document: a `## Slots` heading, then one `### {{SLOT_n}}` subsection \
per slot, in numeric order, each giving the slot's kind ({kinds}) and what must go there. \
Cover every slot listed above and no others.
{register_block}
{JSON} Use this shape:

{{"slots": "<the whole markdown document>"}}"""


# --- T1: B1, the change request ------------------------------------------------------

T1_B1_CHANGE = """You are writing the **change request** for a maintenance ticket.

A developer has the procedure below in front of them, and the database it runs against. \
They must change it into the target procedure, and this ticket is the only description of \
the change they will get -- so it must cover **every** difference, and it must be readable \
against the current procedure alone.

<current procedure the developer will be given>
{anchor}
</current procedure the developer will be given>

<target procedure -- what it must become; the developer will NEVER see this>
{modified_plsql}
</target procedure -- what it must become; the developer will NEVER see this>

The change happened in these steps, in order. They are phrased against the code as it \
stood at each step, so restate them against the current procedure above:

{steps}

<schema>
{schema}
</schema>

Requirements:
- Cover every behavioural difference between the current procedure and the target. A \
difference you leave out is a difference the developer cannot make.
- **Write it in prose, not in SQL.** Do not write out statements to be pasted in, do not \
include code blocks, and do not include the target procedure or any part of it. This is a \
change request, not a patch.
- **Do not restate what the current procedure already does.** No "the existing X must \
remain unchanged" -- the developer has the procedure and can read it.
- Do not change the parameter list; it is the same in both. Refer to the parameters by \
position ("the first argument"), never by name.
- Write it as a ticket. The **first line must begin with `Summary: `** and states the \
change in one sentence. What follows is **continuous prose, not a numbered list** -- \
describe the state the procedure has to end up in, and let the developer work out how \
many separate edits that implies. A ticket that enumerates one edit per line is a patch \
with the code removed; the counting is part of the job.
{register_block}
{JSON} Use this shape:

{{"change_request": "<the whole markdown ticket>"}}"""


# --- T1: B4, the TODO comment --------------------------------------------------------

T1_B1_FEEDBACK = """

# The previous attempt was rejected

It spelled these out as the database spells them: {spelled}

Say what they are in business terms instead -- "the student's age", not the column name. \
Keep every value exactly as it was; only the names change."""


T1_B4_TODO = """Below is a {dialect} procedure with one block of code removed, and the \
code that was removed. Write the `-- TODO:` comment that a developer would have left in \
its place.

<procedure with the hole>
{holed}
</procedure with the hole>

<the code that was removed>
{removed}
</the code that was removed>

A real TODO is a **landmark, not a specification**: it names roughly what is missing and \
where it goes, in the loose register a developer writes for themselves. It gestures at \
relationships ("where the id is relative to the third parameter") rather than stating them \
("where skill_id < para_skill_id"). It must not contain exact comparisons, exact literal \
values, or code.

One paragraph, no line breaks, no leading `--`.

{JSON} Use this shape:

{{"todo": "<the comment text>"}}"""


# --- T1: C1, the constant names ------------------------------------------------------

T1_C1_CONSTANTS = """Below is the core of a {dialect} procedure. Its parameters have been \
replaced with `<argN>` placeholders and its constants are to be replaced with named \
placeholders. Give each **occurrence** of a constant a semantic name.

<core>
{core}
</core>

<the constant occurrences, each shown where it sits>
{constants}
</the constant occurrences, each shown where it sits>

<what the procedure does>
{wellrounded_prompt}
</what the procedure does>

Requirements:
- Name **every** occurrence in the list, by its number. None omitted.
- Names are UPPER_SNAKE_CASE, and say what the constant *means at that site* \
(`PASS_THRESHOLD`, `INACTIVE_MARKER`), never what it looks like (`VALUE_1`, `NUMBER_60`).
- The same literal value can mean different things in different places. Where it does, \
give those occurrences **different** names -- a `1` added to a running total is not the \
same constant as a `1` an identifier is compared against.
- Give two occurrences the **same** name only when they are the same value playing the \
same role. Two occurrences with the same name but different values is the one thing that \
cannot work, because the name has to resolve back to a single value.
- Give each a short description: what role it plays at that site, in business terms. \
Say what the value *means* ("the passing score", "the marker written to a suspended \
student"), not which column it is written to -- the developer has the schema and the core, \
and locating the site is part of the work.
{feedback}
{JSON} Use this shape:

{{"constants": [{{"occurrence": <the number from the list>, \
"name": "<UPPER_SNAKE_CASE>", "description": "<one line>"}}]}}"""

T1_C1_FEEDBACK = """
# Missing on the previous attempt

These occurrences were not named, and every one of them needs a name:

{missing}
"""


# --- T1: C2, the source-dialect procedure --------------------------------------------

T1_C2_TRANSLATE = """Translate this {source_dialect} stored procedure into an equivalent \
{target_dialect} stored procedure.

<procedure>
{procedure}
</procedure>

<schema>
{schema}
</schema>

Requirements:
- **Behavioural equivalence, not textual match.** Against the same schema and the same \
starting data, the translation must leave exactly the same final table state.
- Preserve the control flow, the reads and writes, the null handling and the edge-case \
behaviour of the source.
- Translate dialect-specific constructs idiomatically: the procedure skeleton, data types, \
built-in functions, cursors, exception names, dynamic SQL.
- Keep the same procedure name and the same parameters, in the same order, with the \
equivalent types.
- Do not add behaviour the source does not have.
{notes}
{JSON} Use this shape:

{{"procedure": "<the complete translated procedure>"}}"""


# --- T1: B2, the slow version --------------------------------------------------------

T1_B2_DEGRADE = """Below is a {dialect} stored procedure. It is the **reference** \
implementation. Write the **legacy version** of it: a procedure that does exactly the \
same thing and is written the way slow production code is actually written.

<reference procedure>
{modified_plsql}
</reference procedure>

<schema>
{schema}
</schema>

Apply at least {count} of these patterns, each at a place where the procedure really \
does more database work because of it:

1. `per_row_dml` -- a set-based UPDATE / DELETE / INSERT ... SELECT becomes a cursor or \
FOR loop over the matching rows with one DML statement per row.
2. `n_plus_one` -- a join, or an IN / EXISTS sub-query, becomes a loop over one table \
with a separate SELECT per row looking up the other.
3. `recompute_in_loop` -- an aggregate, count or existence test that the reference \
computes once is recomputed inside every iteration of a loop.
4. `filter_in_plsql` -- a DML statement with a WHERE clause becomes a loop over *every* \
row of the table, with the condition tested in PL/SQL and the DML issued per row.
5. `refetch` -- a value fetched once with SELECT INTO is fetched again, with the same \
query, at every place it is used.
{extra_patterns}
Hard rules:
- **Identical behaviour.** Same procedure name and parameter list, exactly. For every \
possible input: the same final database state, the same order of effects wherever the \
order changes the outcome, the same exceptions raised or handled. If the reference \
processes rows in a particular order, so must you.
- **Every loop iterates over rows** -- of a table, a query, or a cursor. Never over a \
numeric range, never a busy loop, no sleeps, no random values, no DDL, no dynamic SQL, \
no temporary tables, no new tables or columns.
- **Nothing extra happens.** No new writes, no logging, no changed literals or \
comparisons. The slow version must not do anything observable that the reference does not.
- **Rows are addressed by their columns**, as the reference addresses them -- by key or \
by the same predicate, one row at a time. Never by `ctid` or `ROWID`.
- **No tell-tale comments.** Do not mention performance, efficiency, optimisation, the \
reference, or this rewrite anywhere in the code. Ordinary comments are fine.
- Keep the dialect's identifier quoting exactly as the reference has it.
{dialect_notes}
{feedback}
{JSON} Use this shape:

{{"degraded_plsql": "<the complete slow procedure>",
 "patterns": [{{"pattern": "<name from the list>", "site": "<one line: where it was applied>"}}]}}"""

T1_B2_ORACLE_PATTERNS = """6. `row_by_row` -- BULK COLLECT / FORALL becomes a plain \
cursor loop that fetches and applies one row at a time.
"""

T1_B2_FEEDBACK = """
# The previous attempt was rejected

{problem}

Write it again, without that."""
