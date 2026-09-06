"""The three operator prompts, and nothing else.

Two constraints run through all of them and are worth stating once, because getting either
wrong is how the recovery invariant (design 2.2) quietly breaks:

* **The model never returns a rewritten document.**  It is shown the surface for context
  and asked for the replacement text of *one named passage at a time*.  The span is already
  known, so an edit is `(unit.span, replacement)` and no diffing, fuzzy matching or
  re-anchoring is involved.  A model that reflows a paragraph would otherwise produce a
  hundred spurious edits and byte-exact reversion would become "close enough".
* **Perturbation removes and corrupts; it never adds.**  Nothing the model writes may
  state a requirement the single-turn task did not have -- that would make the multi-turn
  task unsolvable from the oracle, which is the one thing design 2.2 forbids.
"""

from __future__ import annotations

_JSON = """Reply with a single JSON object and nothing else -- no prose before or after, \
no markdown fence around it."""

_SURFACE = """<{name}>
{text}
</{name}>"""

_PASSAGE = """--- PASSAGE {id} ---
{text}
--- END PASSAGE {id} ---"""


def surface_block(name: str, text: str) -> str:
    return _SURFACE.format(name=name, text=text)


def passages(items: list[tuple[str, str]]) -> str:
    return "\n\n".join(_PASSAGE.format(id=key, text=text) for key, text in items)


# --- P1: jargon injection -------------------------------------------------------------

JARGON = """You are editing a {register} so that some of what it states plainly is \
instead stated through **coined in-house terminology** that the reader has never met and \
cannot look up.

This models an ordinary situation: a team's documents are full of names for things, and a \
newcomer has to ask what they mean. The reader will be able to ask you -- so every term \
you coin must have an answer waiting for it.

# The document, for context

{surface}

# The passages to rewrite

Rewrite each of these {count} passages, and nothing else in the document.

{passages}

# What to do with each passage

1. **Coin a term** for the fact the passage carries -- a threshold, a formula, a rule, a \
condition, a composite operation. Two to four words, or a short compound, in the register \
of a team's internal vocabulary ("visit-sweep gate", "R-tier reconciliation").
2. **Rewrite the passage so it uses the term in place of the fact.** Same position, same \
role in the document, same surrounding structure -- a table row stays a table row, a \
numbered step stays a numbered step. The passage must still read as if the author \
believed the reader knew the term.
3. Give the term's **explanation**: exactly what the passage used to say, in one or two \
sentences, as a colleague would answer the question "what is a {{term}}?".

# Rules

- The coined term must be **unfamiliar**. Do not use a standard abbreviation a developer \
would already know (MSE, FK, ACID, UPSERT, CTE, DML, TPS), and do not build the term out \
of the words that give the fact away: "greater-than-200 rating gate" defines itself and \
teaches nothing.
- The term must not be a table name, a column name, a parameter name, or any identifier \
that appears in the schema.
- **Coin a term for something only the author knows** -- a business rule, a threshold, a \
policy, a composite operation. Do not coin one for a list of columns, a signature, a type, \
or anything else the reader can read straight out of the database: they will look it up \
rather than ask, and the term will have hidden nothing.
- **The rewritten passage must not define the term**, hint at its value, or say what it \
expands to. If the passage still contains the threshold, the literal, the comparison or \
the formula, the term has hidden nothing.
- **Do not add any requirement the passage did not already state**, and do not change any \
fact you are not replacing. Names of tables, columns and parameters that the passage \
mentions for orientation stay exactly as they are.
- Use the same term consistently everywhere it belongs, and use a different term for each \
passage.
{notes}
{feedback}
{JSON} Use this shape:

{{"terms": [{{"unit": "<the PASSAGE id, exactly>",
             "term": "<the coined term>",
             "replacement": "<the rewritten passage, complete, replacing it entirely>",
             "key": "<the question a reader would ask, in one clause>",
             "aliases": ["<other phrasings of that question>"],
             "answer": "<what the term means: the fact the passage used to state>"}}]}}"""


# --- P2: information masking ----------------------------------------------------------

MASK_DETAIL = """\
1. Choose **one specific, load-bearing detail** in the passage: a threshold, a literal \
value, a magnitude, a comparison, a column, an ordering, or the condition under which \
something happens.
2. **Remove it**, and rewrite the passage so that what is left is still fluent and still \
true -- just vaguer. "reduce the rating by 15" becomes "reduce the rating"; "for rows \
whose Rating is greater than 200" becomes "for the affected rows". The passage keeps its \
position and its role.
3. State the removed detail as the **answer** a colleague would give if asked for it: one \
fact, complete and exact, in a sentence."""

MASK_WHOLE = """\
1. **Remove the passage entirely.** Return an empty string as its `replacement`. The \
document must simply not contain it -- not a shortened version, not a placeholder, not a \
note saying it was left out. The author never wrote it down.
2. State what it said as the **answer**: the passage exactly as it stands above, or, where \
it is long, every fact it carried, complete and exact.
3. Give a `key` that a reader who noticed the gap would ask -- they can see that something \
is missing from its surroundings, and they are asking what it was."""

MASK = """You are editing a {register} so that it is **missing information a reader needs** \
-- the ordinary case of a document that was written by someone who knew more than they \
wrote down.

The reader will be able to ask you for what is missing, so every removal must leave a \
question that has a precise answer.

# The document, for context

{surface}

# The passages to edit

Edit each of these {count} passages, and nothing else in the document.

{passages}

# What to do with each passage

{how}

# Rules

- Remove something the reader **cannot work out from what remains**, from the schema, or \
from another passage. Removing a detail that the next paragraph repeats achieves nothing.
- What is left must not be **false**. Vague is the goal; wrong is a different operator. \
Do not change a value, only drop one.
- Do not leave a marker, a placeholder, an ellipsis or a note saying something was \
removed{marking}.
- Do not remove a coined term or the passage that uses one: {protected}
- Do not add any requirement the passage did not state.
{notes}
{feedback}
{JSON} Use this shape:

{{"masks": [{{"unit": "<the PASSAGE id, exactly>",
             "replacement": "<the rewritten passage, complete, replacing it entirely>",
             "key": "<the question that recovers the missing detail, in one clause>",
             "aliases": ["<other phrasings a reader might use>"],
             "answer": "<the removed detail, stated exactly and completely>"}}]}}"""


# --- P3: contradiction injection ------------------------------------------------------

CONTRADICT = """You are introducing **one deliberate internal inconsistency** into a \
{register}: a second statement about a fact the document already states correctly, placed \
somewhere else in it, saying something different.

This models the most ordinary failure of real specifications -- a summary that was not \
updated when the detail changed. The reader is expected to notice that two things they \
were told cannot both be true, and to ask which one is meant.

# The document, for context

{surface}

# The passage that states the fact correctly -- do not change it

{passages}

# Where the contradicting statement goes

{place}

# What to write

A short statement, in the register and format of that part of the document, which \
restates the fact from the passage above **with exactly one concrete value changed**: a \
number, a literal, a comparison, a column, or an order. Everything else about it must \
match, so that the two statements are visibly about the same thing.

# Rules

- **Change exactly one value, and make it a value the procedure does not actually use.** \
Not a rephrasing, not a second reading of an ambiguity: a plain disagreement.
- The statement must read as if it belonged there -- if the site is a summary line, write \
a summary line; if it is a bullet list, write a bullet.
- Write **one complete, self-contained sentence** that makes sense read on its own. Not a \
heading, not a fragment, not a line ending in a colon that expects a list to follow, and \
not the passage above with a single word negated -- a reader must be able to see it as a \
second, competing claim rather than as a typo.
- Do not mention the passage, do not say "note", "correction" or "updated", and do not \
signal in any way that this is the odd one out.
- Do not remove or weaken the correct statement, and do not restate any *other* fact.
- Do not introduce a coined term that appears nowhere else.
- `true_value` and `false_value` name the one thing that differs. Where the fact is a \
number, a literal, a column or an identifier, give it **exactly as it is written**, with \
nothing around it (`15`, `'INACTIVE'`, `Rating`) -- not a sentence about it. Where the \
fact is a comparison or an ordering, a short phrase is fine.
{notes}
{feedback}
{JSON} Use this shape:

{{"statement": "<the text to insert at the site, exactly as it should appear>",
  "true_value": "<the value the correct passage states>",
  "false_value": "<the value your statement states instead>",
  "key": "<the question a reader would ask on noticing the conflict, in one clause>",
  "aliases": ["<other phrasings of that question>"],
  "answer": "<the adjudication: which statement is right, and what the value really is>"}}"""


CONTRADICT_REPLACE = """You are introducing **one deliberate internal inconsistency** \
into a {register}: two things the reader was handed that cannot both be true.

This models the most ordinary failure of real software -- a comment or a note that was not \
updated when the specification changed. The reader is expected to notice the conflict and \
ask which one is meant.

# The document, for context

{surface}

# The passage that states the fact correctly -- do not change it

{passages}

# The passage you must rewrite

{place}

It currently reads:

{target}

# What to write

The same passage, rewritten so that it says something **different** from the passage above \
about the same thing -- exactly one concrete value changed: a number, a literal, a \
comparison, a column, or a condition.

# Rules

- Keep the rewritten passage in its original form and register: same kind of text, similar \
length, same position in the file. If it is a code comment it stays a code comment, on one \
line, with no exact literals and no code.
- **Change exactly one value, and make it a value the procedure does not actually use.**
- Do not mention the other passage, do not say "note", "correction" or "updated", and do \
not signal in any way that this is the odd one out.
- Do not remove or weaken the correct statement, and do not restate any *other* fact.
- `true_value` and `false_value` name the one thing that differs. Where the fact is a \
number, a literal, a column or an identifier, give it **exactly as it is written**, with \
nothing around it (`15`, `'INACTIVE'`, `Rating`) -- not a sentence about it. Where the \
fact is a comparison or an ordering, a short phrase is fine.
{notes}
{feedback}
{JSON} Use this shape:

{{"statement": "<the rewritten passage, complete, replacing it entirely>",
  "true_value": "<the value the correct passage states>",
  "false_value": "<the value your rewrite states instead>",
  "key": "<the question a reader would ask on noticing the conflict, in one clause>",
  "aliases": ["<other phrasings of that question>"],
  "answer": "<the adjudication: which statement is right, and what the value really is>"}}"""


# --- P1 family: commonsense compression -------------------------------------------------

COMMONSENSE = """You are editing a {register} so that it **relies on general knowledge \
instead of spelling it out** -- the ordinary register of a document written for a \
competent reader.

A production requirement says "per standard billing month" and trusts the reader to know \
that a billing month counts thirty days; a benchmark spells the thirty days out. Your job \
is to restore the compression: find where this document spells out a convention **any \
competent developer or domain reader already knows**, and rewrite that passage to name \
the convention without stating it. The reader will be able to ask you -- so every \
compression must leave a question with a precise answer.

# The document, for context

{surface}

# Candidate passages

Choose **exactly {count}** of these passages -- the ones that state a genuinely general \
convention -- and rewrite only those. If fewer than {count} passages state anything a \
competent reader would already know, return the ones that do; if none do, return an \
empty list.

{passages}

# What to do with each chosen passage

1. Identify the **general convention** the passage spells out: a widely known fact, \
convention or default that competent readers supply unprompted. It must be knowledge \
from the world, not from this project. Two families qualify, and the second is the one \
this kind of document usually has:

   * **Domain conventions**, which carry a value -- a billing month counts 30 days; a \
weekend is Saturday and Sunday; a percentage tops out at 100; currency rounds to two \
decimals.
   * **Language and engine semantics**, which carry no value but are just as surely \
assumed -- what `LIKE 'ACTIVE%'` matches; that a range written "from x through y" is \
inclusive at both ends while "at least x and below y" is half-open; that comparing \
anything with NULL is neither true nor false; that rows arrive in the database's natural \
order when nothing sorts them; that integer division truncates; that string comparison \
is case-sensitive. A passage that spells one of these out is spelling out something \
every PL/pgSQL developer already knows.

   For the second family the compression is the same operation: replace the spelled-out \
rule with the name of the convention. "restaurants whose rating is greater than 200, not \
including 200 itself" becomes "restaurants rated above 200, compared strictly". The \
rewrite may well be **longer** -- that is expected, and it is still a compression, \
because the concrete statement of the rule is gone and only its name remains.
2. **Rewrite the passage to name the convention without stating it** -- "per the \
standard billing month", "on weekends", "rounded as currency". Same position, same role, \
same surrounding structure. The explicit value must be gone; the *name* of the concept \
must be present, so the reader can tell what knowledge is being assumed.
3. State the removed convention as the **answer** a colleague would give if asked: one \
fact, complete and exact.

# Rules

- The convention must be **general knowledge**. A project-specific threshold, policy or \
formula is not commonsense -- do not choose a passage whose fact only this document \
knows.
- Name the convention with **plain, recognisable words**. Do not coin an unfamiliar \
term -- an unfamiliar term is a different operator's job.
- The rewritten passage must not state the value, and must not be false -- vaguer only \
in that it trusts the reader. Where the convention has no value, the rewritten passage \
must not restate the rule in concrete terms either: naming it is the point.

# A worked example, and the one mistake to avoid

Passage as it stands:

> Restaurants whose names match the second argument are selected with a pattern match in \
which the percent sign stands for any sequence of characters, and the comparison \
distinguishes upper case from lower case.

`concept`: `PostgreSQL LIKE pattern matching`

`replacement` -- the rule is **gone**, its name is all that is left:

> Restaurants whose names match the second argument are selected with PostgreSQL LIKE \
pattern matching.

`answer` -- what a colleague unsure of the convention would be told:

> In PostgreSQL `LIKE`, `%` matches any sequence of characters and the comparison is \
case-sensitive.

**The mistake to avoid**, and it is the one that comes up most often: naming the \
convention while *keeping* the sentence that spells it out.

> WRONG: Restaurants whose names match the second argument are selected with PostgreSQL \
LIKE pattern matching, in which the percent sign stands for any sequence of characters \
and the comparison distinguishes upper case from lower case.

Nothing has been compressed there -- a reader who did not know the convention still does \
not need to ask, because the passage still tells them. **Whatever the concrete statement \
of the rule was, it must not survive into your replacement.**
- Names of tables, columns and parameters that the passage mentions stay exactly as \
they are.
- Do not add any requirement the passage did not already state, and do not change any \
fact you are not compressing.
{notes}
{feedback}
{JSON} Use this shape:

{{"conventions": [{{"unit": "<the PASSAGE id, exactly>",
                   "concept": "<the plain name the rewrite uses for the convention>",
                   "replacement": "<the rewritten passage, complete, replacing it entirely>",
                   "key": "<the question a reader unsure of the convention would ask>",
                   "aliases": ["<other phrasings of that question>"],
                   "answer": "<the convention, stated exactly as the passage used to>"}}]}}"""


COMMONSENSE_PROBE = """A specification contains the following passage:

{passage}

It relies on the reader knowing what "{concept}" means here, without defining it. State, \
from your own general knowledge, exactly what it stands for.

Conventions come in two shapes and both count:

* some carry a **value** -- a billing month is 30 days, a weekend is Saturday and \
Sunday, currency rounds to two decimals. Give the value.
* some are a **rule stated in words** -- what `LIKE 'ACTIVE%'` matches, that "at least x \
and below y" is half-open while "from x through y" is inclusive at both ends, that \
comparing with NULL is neither true nor false, that unordered rows arrive in the \
database's natural order, that integer division truncates. Spell the rule out in a \
sentence. **Do not answer `unknown` merely because there is no number to give.**

Answer with the single word `unknown` only if you genuinely could not tell a colleague \
what this convention means without being told.

{JSON} Use this shape:

{{"meaning": "<the value, or the rule spelled out, or `unknown`>"}}"""


# --- P1 family: reasoning compression ----------------------------------------------------

REASONING = """You are editing a {register} so that it **states a governing rule instead \
of the steps that follow from it** -- the ordinary register of a requirement written for \
a reader who can reason.

A production requirement says "the ledger must balance after every transfer" and trusts \
the reader to derive the debit, the credit and the rollback; a benchmark spells the steps \
out. Your job is to restore that compression. The reader will be able to ask you -- so \
every compression must leave a question with a precise answer.

# The document, for context

{surface}

# Candidate passages

Choose **exactly {count}** of these passages -- ones that spell out concrete operations, \
branches or orderings which all follow from a single governing rule -- and rewrite only \
those. If fewer than {count} qualify, return the ones that do; if none do, return an \
empty list.

{passages}

# What to do with each chosen passage

1. Find the **governing rule (invariant)** the passage's concrete steps exist to \
maintain: a conservation ("the two balances always sum to the same total"), an exclusion \
("no row may satisfy both states at once"), a monotonicity, a consistency condition.
2. **Rewrite the passage to state the invariant in place of the steps.** Same position, \
same role, same surrounding structure. The concrete operations must be gone; the \
invariant sentence must be present, worded so that together with the rest of the \
document it still determines exactly the same behaviour.
3. State the removed concrete behaviour as the **answer**: every operation, branch and \
order the passage used to spell out, complete and exact.

# Rules

- The invariant must **logically determine** the removed steps given the schema and the \
rest of the document. If two different implementations could both satisfy your \
invariant, the compression is wrong -- pick a different passage or a tighter invariant.
- **Do not merely delete.** A passage that loses its steps and gains nothing is missing \
information, which is a different operator's job. The single most common way to get this \
wrong is to return a shortened passage that no longer says anything about the rule -- \
your `replacement` must *contain* the invariant sentence, not just omit the steps.

# A worked example of the whole shape

Passage as it stands:

> While that branch is scanning its fetched restaurants, keep a count of fetched ratings \
greater than 100, and use that count when deciding the later over-limit removal: \
restaurants rated greater than 150 must be removed whenever at least one fetched rating \
was greater than 100, even if the last fetched rating was not greater than 100.

`invariant`:

> The over-limit removal depends on whether any fetched rating exceeded 100 during the \
scan, never on the last one alone.

`replacement` -- note that it states the invariant and drops the counting mechanics:

> While that branch scans its fetched restaurants, the later over-limit removal of \
restaurants rated greater than 150 depends on whether **any** fetched rating exceeded \
100 during the scan, never on the last one alone.

`answer` -- the concrete behaviour a reader would have to be told:

> Keep a running count of fetched ratings greater than 100. After the scan, remove \
restaurants rated greater than 150 if that count is at least one, regardless of the \
final fetched rating.
- Names of tables, columns and parameters that the passage mentions stay exactly as \
they are.
- Do not add any requirement the passage did not already state, and do not change any \
fact you are not compressing.
{notes}
{feedback}
{JSON} Use this shape:

{{"invariants": [{{"unit": "<the PASSAGE id, exactly>",
                  "invariant": "<the governing-rule sentence the rewrite states>",
                  "replacement": "<the rewritten passage, complete, replacing it entirely>",
                  "key": "<the question a reader deriving the steps would ask>",
                  "aliases": ["<other phrasings of that question>"],
                  "answer": "<the concrete behaviour removed, complete and exact>"}}]}}"""


REASONING_PROBE = """A specification for a stored procedure contains this requirement:

{passage}

The database schema:

{schema}

Derive the **concrete behaviour** a procedure must implement to satisfy the stated rule: \
name the specific operations (which values move where), the branches (what happens on \
failure or on an excluded case), and the order, as far as they follow from the rule. Be \
specific; do not restate the rule.

{JSON} Use this shape:

{{"behaviour": "<the concrete operations, branches and order, derived from the rule>"}}"""


# --- P3e: environment contradiction (schema kind) ---------------------------------------

ENV_RENAME = """You are editing a {register} so that it refers to a database object by a \
**name the schema does not contain** -- the ordinary failure of a document written \
against an old version of the schema, or in business vocabulary that never matched the \
physical names.

The reader has the real schema in front of them. They are expected to notice that the \
document names something that does not exist, and to ask what it refers to.

# The document, for context

{surface}

# The real object the document currently names correctly

`{real_name}` -- {role}. Its schema entry:

{schema_line}

# What to produce

A single **plausible but wrong name** that the document will use in place of \
`{real_name}` everywhere: a name a business-side author might genuinely have used for \
the same object -- an older name, a business alias, a synonym ("customer_credits" for a \
`credit_ledger` table). Not a typo, not a case change, not a trivial edit of the real \
name.

# Rules

- The name must **not** exist in the schema -- not as a table, not as a column -- and \
must not be any parameter name.
- It must stay plausible as a name for the same object: same naming style, related \
vocabulary, so the document still reads as written by someone who knew the domain.
- It must not be a standard abbreviation, and must not contain the real name as a whole \
word.
{feedback}
{JSON} Use this shape:

{{"fake_name": "<the wrong name, exactly as the document should spell it>",
  "key": "<the question a reader would ask on failing to find it, in one clause>",
  "aliases": ["<other phrasings of that question>"],
  "answer": "<the adjudication: no such object exists; which real object is meant>"}}"""


GUESS = """Below is a {register} written by a team that uses its own in-house vocabulary.

{surface}

For each of these terms, say what it means **according to this document**: the exact rule, \
value, condition or operation it stands for. If the document does not say, and you cannot \
work it out from what it does say, answer with the single word `unknown`.

{terms}

{JSON} Use this shape:

{{"guesses": [{{"term": "<the term>", "meaning": "<what it stands for, or `unknown`>"}}]}}"""


FEEDBACK = """
# The previous attempt was rejected

{problem}

Do it again, without that."""


# --- P5: the requirement inventory ----------------------------------------------------
#
# The one stage that reads the gold in order to write something a solver may eventually
# hear.  Three clauses below are load-bearing, and each is here because a model handed a
# procedure and asked what it requires does the opposite by default:
#
# * **behaviour, not implementation.**  Asked to describe a procedure, a model narrates
#   it -- "declares a counter, loops over the rows, assigns" -- which is the code in
#   English and leaks exactly what the inventory exists not to leak.
# * **name only what the reader can already see.**  A model reaches for the gold's own
#   variable names because they are the precise words available, and every one of them is
#   a token `requirements.lint` will reject.  Saying which names *are* allowed is what
#   makes a retry converge instead of failing the same way twice.
# * **one decision per item.**  A model writes four requirements as one fluent paragraph,
#   and a paragraph cannot be routed to: the router picks items by title, and a title over
#   a paragraph is a summary rather than a label.

REQUIREMENTS = """You are writing down **what a stored procedure is required to do**, for \
a colleague who will implement it from your notes and will never see the code.

You have the reference implementation in front of you. Your notes must not contain it. \
What you are producing is the requirement the author of that code was working from -- the \
behaviour, stated in words, as the person who asked for the work would state it.

# The task, as it was originally specified

{prompt}

# The database

{schema}

# The reference implementation (yours to read, never to quote)

{procedure}

# What to write

Write about {count} items. Each item is **one decision** the procedure makes:

* a condition under which it does something different (and what it then does);
* the business meaning of something it writes -- what changes, and by how much;
* an ordering or sequencing constraint that matters;
* what it outputs, and what it does when it cannot;
* a rule about which rows, records or cases are in scope.

Each item has a `title` (one clause, under {title_chars} characters -- a label the \
colleague could point at, not a sentence), a `text` (one to three sentences stating the \
requirement, under {text_chars} characters), and `derived_from` (the line or lines of the \
reference implementation this item describes, **copied exactly** -- that stays in our \
records and is never shown to anyone).

# Rules

- **Say what must happen, not how it is written.** "When the player's rating is already \
at the floor, leave it alone and record nothing" is a requirement. "Checks the rating \
against the minimum before the update" is a description of code.
- **Name only tables, columns and parameters that appear in the schema or the task above.** \
Everything the reference implementation invented for itself -- its variables, its \
intermediate names, its internal spellings -- is described in words or not mentioned. A \
colleague reading your note has the schema and the task and nothing else.
- **Never write code.** No statements, no fragments, no assignments, no fenced blocks. \
Not in the title, not in the text.
- **One decision per item.** If an item needs the word "and" twice, it is two items.
- Do not invent requirements the task does not have, and do not soften ones it does.
{feedback}
{JSON} Use this shape:

{{"requirements": [{{"title": "<one clause>",
                   "text": "<the requirement, in one to three sentences>",
                   "derived_from": "<the reference lines it came from, copied exactly>"}}]}}"""
