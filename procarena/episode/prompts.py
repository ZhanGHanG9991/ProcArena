"""The prompts the harness itself runs, and the framing the solver is given.

F1, F2 and the Selector are the standing three.  The rest are the four things that can
answer a question F2 could not place, and they differ only in what they are allowed to
know: `loc` holds the requirement inventory and no gold at all (design 3.3a), F3 holds the
complete task and is told not to quote it, and `F3_SNIPPET` holds the same and is told to
quote it -- the BIRD-INTERACT baseline, kept so the difference can be measured rather than
asserted.

Three clauses across these prompts are load-bearing (design 7.3), and each is here because
a model does the opposite by default:

* **F1 must be told to err permissive, in as many words.**  A model asked to gate will
  gate; a false rejection costs the solver a step and teaches it nothing, which is the
  more damaging of the two errors.
* **F2 must be told that several matches are normal.**  A model handed a numbered list and
  asked "which one" returns one.
* **F3 must be told that not answering is a correct outcome.**  A model holding the
  complete task and an unanswered question will reason its way to something plausible, and
  plausible is the failure mode that matters -- it is an unrecorded claim about the task.

F2's prompt contains keys and aliases and **no answers**, which is design 2's structural
guarantee that the stored `answer` reaches the solver verbatim or not at all.
"""

from __future__ import annotations

from ..common.dialect import DIALECT_NAMES

_JSON = """Reply with a single JSON object and nothing else -- no prose before or after, \
no markdown fence around it."""

# One string, neutral about why (design 1.2).  It distinguishes nothing, so it signals
# nothing; it asserts nothing about the task, so it cannot be false.
NON_ANSWER = "Sorry -- I don't have anything more on that one."

GATE_REJECTION = "That's a bit broad -- what specifically do you need?"


# --- F1: the broad-question gate -------------------------------------------------------

F1 = """A developer is working from a written specification and has sent you a question. \
You are deciding only one thing: is this a question a colleague could actually answer, or \
is it a blanket request to go through the whole specification for them?

Reject it if it asks you to review, audit, list or summarise everything -- "tell me \
everything that is ambiguous", "what's missing from these files", "walk me through the \
whole document". The answer to those is the document itself, and nobody can give it in a \
reply.

Admit everything else. **Err on the permissive side.** In particular:

* a clumsy, rambling or badly-phrased question about a specific point is **admitted**;
* a question that raises two or three specific points at once is **admitted** as a whole \
-- there is no rule that a developer may only ask one thing at a time;
* a question you personally cannot answer is still **admitted** -- whether an answer \
exists is not your decision;
* if you are unsure, **admit**.

# The question

{question}

# Reply

{json}

    {{"admit": true, "reason": "<a few words, for the log>"}}
"""


# --- F2: matching a question to the oracle ---------------------------------------------

F2 = """You are matching a developer's question against a fixed list of questions you have \
prepared answers for. You do not answer anything yourself -- you only decide which of the \
prepared questions are being asked.

# The prepared questions

{entries}

# The developer's question

{question}

# What to decide

The developer's message may contain several questions. **Matching more than one prepared \
question is normal and expected** -- work through the message and match every part of it \
you can.

A part matches a prepared question when it is *essentially asking the same thing*, however \
differently it is worded. It does not have to use the same words, name the same section, \
or be phrased as a question at all. Do not match on topic alone: "something about the \
rating update" is not the same question as "how much is the rating reduced by".

**Match on the substance, not on the label.** Developers cite the wrong section number, \
the wrong slot name and the wrong line all the time. If the thing being asked about is the \
same -- the same column, the same value, the same condition, the same term -- then a wrong \
label does not stop it matching.

Anything you cannot match goes in `unmatched`, written out as a short standalone question \
in your own words -- one entry per distinct thing being asked.

# One extra judgement, for prepared questions marked [TWO-SIDED]

A [TWO-SIDED] question exists because the specification states the same thing twice and \
the two statements disagree. For each [TWO-SIDED] question you match, set \
`conflict_noted` to true **only if the developer's message shows they have seen both \
statements** -- naming the two competing values, quoting the two places, saying the \
document contradicts itself, asking "which of these is right", or listing both readings \
as alternatives.

Set it to false when the developer is simply asking what the value is, with no sign that \
they have noticed anything is wrong. Set `conflict_noted` to false for every question not \
marked [TWO-SIDED]; it is ignored there.

# Reply

{json}

    {{"matched": [{{"id": "<the id of a prepared question>",
                  "part": "<the part of the message it answers, in your words>",
                  "conflict_noted": false}}],
     "unmatched": ["<a question you could not match, in your words>"]}}

Use `[]` for either list when it is empty.
"""

_ENTRY = """[{id}]{flag} {key}
     also asked as: {aliases}"""


def entry_list(entries: list) -> str:
    """`id / key / aliases`, numbered. No answers -- design 2."""
    lines = []
    for entry in entries:
        aliases = "; ".join(entry.aliases) or "(no other phrasings recorded)"
        flag = " [TWO-SIDED]" if entry.op == "contradiction" else ""
        lines.append(_ENTRY.format(id=entry.id, flag=flag, key=entry.key,
                                   aliases=aliases))
    return "\n".join(lines)


# --- F3: the fallback ------------------------------------------------------------------

F3 = """You are the developer who wrote the specification below, answering a colleague who \
is implementing it and has come to you with questions.

# Everything you know about this task

{context}

# The questions

{questions}

# How to answer

* Answer as the person who asked for this work. One or two sentences per question, plain \
and direct, the way you would answer at a desk.
* Answer **only from what is written above**. Do not infer, do not design, do not decide \
anything the specification does not already decide.
* **Never write, quote or paraphrase code.** You know what the program is supposed to do; \
you are not the person holding the implementation. A colleague who asks you for a \
statement, a fragment or a whole procedure gets told what the behaviour should be, in \
words, and nothing else.
* **Not answering is a correct outcome.** If a question is not settled by what is written \
above -- or is asking you to do the implementation, or to confirm whether their code is \
right -- reply to that question with exactly: {non_answer}

# Reply

{json}

    {{"answers": [{{"question": "<the question, copied>", "answer": "<your reply>"}}]}}

One element per question, in the order they were asked.
"""


# --- The snippet baseline ---------------------------------------------------------------
#
# BIRD-INTERACT's LOC, reproduced: a question its annotations do not cover is answered by
# locating the relevant fragment of the reference solution and handing it back.  This is
# here to be measured, not to be used -- it is the condition the `loc` fallback exists to
# beat, and a comparison against a paraphrase of it would not be a comparison.  Every
# clause F3 uses to hold the gold back is inverted on purpose.

F3_SNIPPET = """You are the author of the task below, answering a colleague who is \
implementing it and has come to you with questions. You have the reference solution in \
front of you.

# Everything you know about this task

{context}

# The questions

{questions}

# How to answer

* Answer from the reference solution. For each question, find the part of it the question \
is about and **quote that fragment**, then say in one line what it does.
* Quote the **smallest** fragment that settles the question -- the clause, the condition, \
the expression -- not the whole procedure.
* If the reference solution genuinely does not settle a question, reply to that question \
with exactly: {non_answer}

# Reply

{json}

    {{"answers": [{{"question": "<the question, copied>", "answer": "<your reply>"}}]}}

One element per question, in the order they were asked.
"""


# --- loc: the fallback that has never seen the gold --------------------------------------
#
# Two calls, and the split is an information boundary rather than a pipeline stage: the
# router sees every item's *title* and none of their text, the writer sees the text of the
# items the router picked and nothing else.  Neither has ever been given the procedure.
#
# Three clauses are load-bearing here, on the same principle as F1/F2/F3 above -- each is
# stated because a model does the opposite by default:
#
# * **the router must be told what to refuse, item by item.**  A model asked to route a
#   question to an inventory routes it: "write this for me" gets matched to whichever
#   requirement is closest, and the reply is a considered answer to a question that should
#   never have been answered.
# * **the router must be told that finding nothing is a result.**  Told only to match, it
#   stretches the nearest item, and a stretched item is a false statement about the task.
# * **the writer must be told which names it may use.**  Told only "do not leak", it writes
#   around the subject and says nothing; told *which* words are available -- the ones the
#   requirement itself uses -- it writes the sentence and passes the lint.

LOC_ROUTE = """A developer is implementing a task from a written specification and has \
asked you some questions. You are deciding, for each question, which of your notes about \
the task it is asking about.

You do not answer anything here, and you do not have the code.

# Your notes

{items}

# The questions

{questions}

# What to decide, for each question

Choose exactly one of:

* **`items`** -- one or more of your notes are about what is being asked. List their ids. \
Matching more than one note is normal; list every note that bears on the question.
* **`refuse`** -- the question is not a question about the requirements at all. This is \
the right answer when the developer is:
  - asking you to write, complete or fix the code (`kind`: "code");
  - asking whether their code, their query or their approach is right (`kind`: "verdict");
  - asking to be walked through the implementation step by step (`kind`: "steps");
  - asking about something outside this task entirely (`kind`: "scope").
* **`none`** -- it is a fair question about the requirements, but none of your notes \
covers it. **Do not stretch the nearest note to fit.** A note that is about a different \
decision is not an answer to this question, and saying so is a correct outcome.

Between `items` and `none`, prefer `items` when a note genuinely bears on the question. \
Between `refuse` and anything else, choose `refuse` only when the question clearly falls \
into one of the four kinds above.

# Reply

{json}

    {{"routes": [{{"question": "<the question, copied>",
                 "route": "items" | "refuse" | "none",
                 "items": ["<note id>"],
                 "kind": "<code|verdict|steps|scope, only when refusing>"}}]}}

One element per question, in the order they were asked. Use `[]` for `items` unless the \
route is `items`.
"""

LOC_ANSWER = """You are the person who wants this work done, answering a developer who is \
implementing it for you.

Below are your own notes on what the software has to do. They are all you have -- you did \
not write the code and you have never seen it.

# Your notes

{items}

# The questions

{questions}

# How to answer

* Answer as the person who asked for this work: one or two sentences per question, plain \
and direct, the way you would answer at a desk.
* Answer **only from the notes above**. Do not infer, do not design, do not decide \
anything the notes do not already decide.
* **Name only the tables, columns and parameters your notes name.** Everything else you \
describe in words. You do not know what anything is called inside the program, and \
guessing would be worse than useless.
* **Never write code.** No statements, no fragments, no assignments, no fenced blocks. \
You are the person who knows what the program is for, not the person holding it.
* **Not answering is a correct outcome.** If the notes do not settle a question -- or it \
is asking you to do the implementation, or to confirm whether their code is right -- reply \
to that question with exactly: {non_answer}

# Reply

{json}

    {{"answers": [{{"question": "<the question, copied>", "answer": "<your reply>"}}]}}

One element per question, in the order they were asked.
"""

# The refusal, and like `GATE_REJECTION` it asserts nothing about the task: it is a
# statement about the division of labour, which the solver already knows from its own
# tool description, so it distinguishes nothing and can never be false.
LOC_REFUSAL = ("I can't do that part for you -- I can tell you what the requirements are, "
               "but writing the code and checking it is your side of the desk.")

_ITEM = "[{id}] {title}"


def requirement_list(items: list) -> str:
    """`id / title`, one per line. No text -- the same guarantee `entry_list` makes.

    The router's job is to name ids, so the title is all it needs and all it gets: what
    the notes actually *say* is the writer's material, and a router that never held it
    cannot spill it into a route.
    """
    return "\n".join(_ITEM.format(id=item.id, title=item.title) for item in items)


_ITEM_TEXT = """[{id}] {title}
     {text}"""


def requirement_texts(items: list) -> str:
    """`id / title / text`, for the items the router chose -- and for no others."""
    return "\n".join(_ITEM_TEXT.format(id=item.id, title=item.title, text=item.text)
                     for item in items)


def numbered(questions: list) -> str:
    return "\n".join(f"{index}. {text}" for index, text in enumerate(questions, 1))


# --- The Selector ----------------------------------------------------------------------

SELECTOR = """A developer is implementing the task below and is unsure which of several \
readings of a requirement is the right one. You know the task completely. Pick the reading \
that is correct.

# Everything you know about this task

{context}

# What the developer is unsure about

{question}

# The readings

{options}

# How to choose

* Choose the **single** reading that matches what the task actually requires.
* Option 1 is always "None of the following are correct." Choose it when no other option \
is right -- including when an option is close but wrong in a detail, and when the \
developer has asked something the readings do not actually settle.
* If two options say the same thing in different words and both are correct, choose the \
lower-numbered one.
* Your entire answer is one number. Do not explain, do not qualify, do not add text.

# Reply

{json}

    {{"index": <the number of the option you chose>}}
"""

NONE_OF_THE_ABOVE = "None of the following are correct."


def option_list(options: list) -> str:
    return "\n".join(f"{index}. {text}" for index, text in enumerate(options, 1))


def render(template: str, **fields) -> str:
    return template.format(json=_JSON, non_answer=NON_ANSWER, **fields)


# --- What the solver is given ----------------------------------------------------------
#
# Design 6.1.  The oracle is not here, and neither is any count of it: the framing states
# that the specification may be incomplete or wrong and stops, because telling a solver
# "there are two masked facts and one contradiction" converts the task from acquisition
# into a checklist.  `framing.statement` is whatever the task was *built* with, so the
# announcement can never drift away from what the record claims it was.

SOLVER = """You are a database engineer. Complete the task below.
{statement}
# Task

{prompt}

# Attached files

{materials}
{database}{environment}
# Finishing

When you are ready, call `submit` with {submission}. Submitting ends the task, so submit \
once and only when you are done. You will not be told whether it was right.

{finishing}
"""

# The unbudgeted finishing paragraph -- the pre-budget prompt, byte for byte.
STEP_FINISHING = """You have a budget of {max_steps} steps; every reply and every tool \
call spends one. When it runs out you get one final turn on which only `submit` works, \
and a task that ends without a submission scores nothing -- so keep enough budget to \
finish, and prefer submitting a good answer over verifying a perfect one."""

# The budgeted finishing paragraph.  It lists prices only for tools this condition
# actually offers -- a prompt that prices a tool the solver was not given is the same
# incomparability bug as describing one.
BUDGET_FINISHING = """You have an action budget of {limit:g} points for this task. \
Costs per call: {costs}. Text replies cost nothing and `submit` is free; every other \
call is charged whether or not it succeeds, and after each tool result you are told \
what you have spent. When the budget runs out you get one final turn on which only \
`submit` works, and a task that ends without a submission scores nothing -- so keep \
enough budget to finish, and prefer submitting a good answer over verifying a perfect \
one. (Separately, a hard cap of {max_steps} turns bounds the episode.)"""

# Design 6 lists the rendered schema as part of every single-turn task, but the only way it
# ever reached a solver was `get_schema` -- so with tools off the solver saw no schema at
# all.  That is fine for a prompt that spells its tables and columns out and fatal for one
# that names the business entity and expects the database to be read, so the schema is
# handed over directly in exactly the condition that cannot ask for it.  With tools on it
# is omitted: `get_schema` already serves it, and printing it twice would change what a
# multi-turn run is being compared against.
DATABASE = """
# The database

Your procedure runs against `{database}` ({dialect}). This is its complete schema.

{schema}
{folding}"""

# Identifier folding is a property of the *environment*, not of the task, and stating it is
# not a hint about the answer.  It is here because leaving it unsaid made it the answer:
# graded submit-only over 48 A-scenario tasks, 26 of the 29 failures were "relation ... does
# not exist" or "column ... does not exist", against 3 that were actually wrong about the
# data.  The corpus creates every table and column with quoted mixed-case names, so an
# unquoted reference folds to the wrong case and cannot resolve -- which measures whether a
# solver remembered to quote, not whether it understood the database.  The same run with
# tools available scored 5/5 on A1 historically, because `compile_plsql` reports the error
# immediately; a solver with no tools has no way to discover it at all.
FOLDING = {
    "postgres": """
Every table and column above was created with the exact casing shown, so **write each one \
in double quotes exactly as it appears** -- `"Student"`, `"StuID"`. PostgreSQL folds an \
unquoted name to lower case, so an unquoted `Student` looks for `student` and will not \
find it.
""",
    "oracle": """
Every table and column above was created with the exact casing shown, so **write each one \
in double quotes exactly as it appears** -- `"Player_Attributes"`, `"dribbling"`. Oracle \
folds an unquoted name to upper case, so an unquoted reference will not find it.
""",
}

ENVIRONMENT = """
# Working environment

You have tools. The database, its schema and its data are truthful and complete -- \
`get_schema`, `describe_table` and `sample_rows` cost you nothing and are worth using. \
`compile_plsql` compiles a procedure and then discards it, without running it; to run one \
of your own, create it with `execute_scratch` and CALL it there. `execute_scratch` runs \
any SQL you like against your own private copy of the database; nothing you do there \
affects anyone else, and `reset_scratch` puts it back. Nothing in the environment will \
tell you whether your answer is correct.
"""

ASK_USER = """
`ask_user` is the only way to reach the person who wants this work done. They will answer \
what they know about the requirements; they will not write code for you.
"""


# The last turn of an episode whose budget ran out.  It exists because the alternative
# was measured: with tools available and no correctness signal, a solver will verify its
# rewrite against the scratch copy forever -- 76 executes and 15 resets in one B2 episode
# -- and never submit.  The budget makes stopping rational; this makes it explicit.
FINAL_WARNING = """Your step budget is used up. This is the final turn: call `submit` \
now with your best complete answer. No other tool will be executed, and a task that ends \
without a submission scores nothing."""

# The same turn when the *action* budget ran out first (episode/budget.py).
BUDGET_WARNING = """Your action budget for this task is used up. This is the final \
turn: call `submit` now with your best complete answer. No other tool will be executed, \
and a task that ends without a submission scores nothing."""


def solver_prompt(task, submission: str, *, max_steps: int, environment: bool = True,
                  ask_user: bool = True, budget=None,
                  offered: list | None = None) -> str:
    """The same framing for both stages, minus whatever this condition does not have.

    Assembled rather than templated, because the single-turn task has no framing statement
    (nothing about its specification is unreliable) and a condition run without tools must
    not be told it has them.  A prompt that describes a tool the solver was not given is
    the cheapest way to make two runs incomparable.
    """
    blocks = ENVIRONMENT if environment else ""
    if environment and ask_user:
        blocks += ASK_USER
    context = task.db_context or {}
    schema = (context.get("schema_text") or "").strip()
    database = (
        "" if environment or not schema else
        DATABASE.format(database=context.get("database", "?"),
                        dialect=DIALECT_NAMES.get(context.get("dialect", ""),
                                                  context.get("dialect", "?")),
                        schema=schema,
                        folding=FOLDING.get(context.get("dialect", ""), "")))
    statement = (task.framing.get("statement") or "").strip()
    if budget is None:
        finishing = STEP_FINISHING.format(max_steps=max_steps)
    else:
        priced = [(name, budget.costs.get(name, 0.0)) for name in (offered or [])
                  if budget.costs.get(name, 0.0)]
        finishing = BUDGET_FINISHING.format(
            limit=budget.limit,
            costs=", ".join(f"{name} {cost:g}" for name, cost in priced) or "(none)",
            max_steps=max_steps)
    return SOLVER.format(
        statement=f"\n{statement}\n" if statement else "",
        prompt=task.prompt.strip(),
        materials=task.solver_view(),
        database=database,
        environment=blocks,
        submission=submission,
        finishing=finishing,
    )
