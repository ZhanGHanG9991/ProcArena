"""Every prompt the pipeline sends, and nothing else.

Kept in one module so the four stages stay readable as control flow and so a prompt change
is a diff against one file.  Each template is followed by the design paragraph it
implements, because most of the constraints below look arbitrary until you know which gate
they exist to satisfy.

Two constraints appear in more than one prompt and are worth stating once here:

* **The signature is frozen.**  G0 rejects any change to `sp`'s parameter list, and the
  regenerated call suite is written against that list, so a drifted signature does not
  merely fail a gate, it invalidates every call.
* **The gold must be deterministic.**  EX (design 6) declares a candidate correct when the
  database state after every call matches gold's.  A gold that reads the clock, calls a
  random function or depends on unordered row selection has no single correct state, so it
  cannot be graded at all -- not by a candidate, and not even against itself.  This is not
  an extra requirement invented here; it is what design 6 needs in order to mean anything.
"""

from __future__ import annotations

# Re-exported: the stages reach the dialect names through this module.
from ..common.dialect import DIALECT_NAMES, DIALECT_NOTES  # noqa: F401

_DETERMINISM = """\
- The procedure must be **deterministic**: the same call against the same starting data \
must always leave exactly the same data behind. Do not use the clock \
(now(), CURRENT_TIMESTAMP, SYSDATE, clock_timestamp()), random values, sequences, \
session or connection state, or any row selection whose result depends on physical row \
order. If you limit or rank rows, make the ordering total and explicit."""


# --- S1: difficulty enhancement (design 2) ------------------------------------------

S1 = """\
You are increasing the difficulty of a reference stored procedure that a text-to-SQL \
benchmark uses as its gold answer.

## Dialect
{dialect}

## Database `{database}`
{schema}

## The original requirement this procedure was written from
{text}

## The original procedure
```sql
{original_plsql}
```
{current_block}{preamble_block}
## Your task -- round {round} of {rounds}

Introduce **exactly one** new rule into the procedure{extend_phrase}, and return the \
complete procedure with that rule applied.

A "rule" is a substantive requirement about what the procedure does to the data: an extra \
condition that changes which rows are affected, a case split with different outcomes per \
branch, an accumulation across rows, an error condition that must be handled, an ordering \
or precedence requirement between existing operations. One rule, not a bundle -- but state \
it as precisely as it needs to be stated. There is no length limit, and a rule that is \
compressed into vagueness is worse than no rule at all, because the next stage has to \
describe it in prose.

Hard requirements:

- The parameter list of `{signature}` is **frozen**. Same parameter names, same types, \
same order, no additions, no removals. The new rule must work through the parameters and \
tables that already exist.
- The result must be **strictly more complex** than the procedure you were given, and \
never simpler. Complexity is measured by counting persistent writes, branches, loops, \
cursors, exception handlers, predicate terms and declared variables: at least one of \
those must go up and none of them may go down. Do not delete or weaken anything that is \
already there.
- The procedure must compile and run against the schema above, on the data as loaded.
{determinism}
- Use only tables and columns that exist in the schema above.
{dialect_notes}
{feedback_block}
Answer with JSON only, in exactly this shape:
{{"round": {round},
  "new_rule": "<the rule you added, in plain language, stated as precisely as needed>",
  "modified_plsql": "<the complete procedure text after applying the rule>"}}
"""

S1_CURRENT = """
## The procedure as it stands after the previous round (extend THIS one)
```sql
{current_plsql}
```
"""

S1_PREAMBLE = """
## Component procedures that already exist in the database (read-only context)
These are created before `sp` and are called by it. You may not modify them, and you must \
not restate them in your answer.
```sql
{preamble}
```
"""

S1_FEEDBACK = """
## Your previous attempt was rejected -- fix this and try again
{feedback}
"""


# --- S2: well-rounded prompt (design 3) ---------------------------------------------

S2 = """\
You are writing the requirement description for a text-to-SQL benchmark task. A solver \
will be given your description, the database schema, and nothing else, and must produce \
the reference procedure below **exactly** in behaviour.

## Dialect
{dialect}

## Database `{database}`
{schema}

## The reference procedure your description must specify
```sql
{modified_plsql}
```
{preamble_block}
## Where this procedure came from

It began as the procedure below, written from the requirement below it, and was then \
hardened by adding the listed rules one at a time.

```sql
{original_plsql}
```

Original requirement:
{text}

Rules added since:
{rules}
{feedback_block}
## What your description must contain

Everything a competent developer needs to reproduce the reference procedure's behaviour \
without seeing it. Concretely, and none of these may be left implicit:

- The exact procedure signature to implement: the name `{signature_name}`, and every \
parameter in order with its name and its type.
- Every table and every column the procedure reads or writes, by their exact names.
- Every literal value the procedure uses, spelled out.
- Every condition, threshold, comparison and boundary, including whether each is strict \
or inclusive.
- Every branch, and what happens in each of its cases -- including the case where nothing \
happens.
- The order in which the operations must occur, wherever a different order would leave \
different data behind.
- Every rule listed above, described in full.
- Any error or exception behaviour, and what the procedure does about it.

## How it must read

- **Plain language only.** Describe what the procedure does in ordinary words. Do not \
invent named terms, abbreviations, codes or a glossary, and do not refer to "Case A" or \
"the phase marker" style labels unless you define them completely on the spot.
- **No SQL.** Do not include the procedure, fragments of it, or pseudo-code. Column, \
table and parameter names are fine -- they are names, not code.
- Do not mention this task, the original procedure, the rules-added list, or the fact \
that anything was hardened. The description must read as a requirement written from \
scratch.

Answer with JSON only, in exactly this shape:
{{"wellrounded_prompt": "<the complete requirement description>"}}
"""

S2_FEEDBACK = """
## Your previous description was judged incomplete

A reviewer compared it against the reference procedure and found that this information \
was missing or unstated:

{missing}

Write the description again, complete this time. Keep everything that was already right; \
add what was missing.
"""


# --- S3: faithfulness gate (design 4) -----------------------------------------------

S3_SCREEN = """\
You are checking whether a requirement description is complete.

Below are a requirement description and the procedure it is meant to specify. Decide \
whether a competent developer, given the schema and the description alone, has enough \
information to write a procedure that behaves **identically** to this one -- same rows \
affected, same values written, same conditions, same order of effects, same error \
behaviour.

Wording may differ freely. Only missing or contradicted *information* counts.

## Dialect
{dialect}

## Database `{database}`
{schema}

## The requirement description
{wellrounded_prompt}

## The procedure it must specify
```sql
{modified_plsql}
```
{bias}
Answer with exactly one word and nothing else: `lossless` if the description is complete, \
`lossy` if it is not.
"""

# Design 4: pass 1 is tuned for recall -- a false positive costs one Pro call, a false
# negative ships a lossy base task. Pass 2 runs neutral: by then the description has been
# repaired against concrete feedback, and a flag can end in dropping the record.
S3_SCREEN_BIAS = """
If you are uncertain, answer `lossy`.
"""

S3_ADJUDICATE = """\
A screening model flagged the requirement description below as incomplete: it claims a \
developer could not reproduce the procedure's behaviour from the description alone. \
Screening is deliberately over-eager, so most flags are wrong. Your job is to decide \
whether this one is right.

## Dialect
{dialect}

## Database `{database}`
{schema}

## The requirement description
{wellrounded_prompt}

## The procedure it must specify
```sql
{modified_plsql}
```

Decide: is there information in this procedure's **behaviour** that the description fails \
to state, such that a developer following the description could reasonably produce a \
procedure that leaves the database in a different state?

- Differences in wording, structure, style, verbosity or ordering of the description are \
not losses.
- An implementation detail that cannot change the resulting data (a variable name, a \
choice between two equivalent formulations) is not a loss.
- A missing condition, threshold, literal, column, branch, order dependency, parameter, \
type or error behaviour **is** a loss.

Answer with JSON only:
{{"genuine": true or false,
  "missing": "<if genuine: exactly what the description fails to state, listed \
concretely enough that a writer can add it without seeing the procedure. If not genuine: \
an empty string.>"}}
"""


# --- S4: call-suite regeneration (design 5) -----------------------------------------

S4 = """\
You are writing the evaluation call suite for a stored procedure. A candidate solution \
will be graded by running this exact sequence of calls against it and against the \
reference procedure below, then comparing the resulting database state. Your calls decide \
what a wrong solution can get away with.

## Dialect
{dialect}

## Database `{database}`
{schema}

## The reference procedure
```sql
{modified_plsql}
```
{preamble_block}{accepted_block}
Write up to {wanted} call statement(s) for `{signature}`.

- They run **in sequence against one database**, in the order you give them, continuing \
from the state left by any calls already accepted above. Later calls see earlier calls' \
effects.
- Every call must execute without error against the data as loaded.
- Together they must drive the procedure through visibly different behaviour: different \
branches taken, thresholds crossed and not crossed, loops that run and loops that do not, \
error paths that trigger and error paths that do not, and at least one boundary value.
- **No two calls may leave the database in the same cumulative state**, and no call may \
leave the state unchanged. A call with no visible effect is worthless for grading and \
will be rejected.
- Use argument values that exist in, or are realistic for, the data shown in the schema \
above. Match the calling form of the dialect exactly.
{feedback_block}
Answer with JSON only:
{{"calls": ["<call statement>", "<call statement>"]}}
"""

S4_ACCEPTED = """
## Calls already accepted, which run before yours
```sql
{accepted}
```
"""

S4_FEEDBACK = """
## Problems with your previous calls -- fix all of them
{feedback}
"""
