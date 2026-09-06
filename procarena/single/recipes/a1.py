"""A1 -- Direct Intent. The scenario with no material, and now no exemption either.

A1 used to be the *identity*: the well-rounded prompt, byte for byte, plus a mechanical
footer.  That made it the floor every other scenario was measured from, and it was the
right shape while the question was "how much does an attachment let the prompt drop?".

It is the wrong shape for the question this stage now asks.  A1's prompt was the single
largest leak in the corpus -- measured over `results/singleturn`, it named 29 of 47 tables,
85 of 239 columns and 36 of 38 literals, at 4,813 characters -- because the well-rounded
prompt is a specification and A1 handed it over unchanged.  A benchmark whose easiest
scenario is "transcribe this specification" is not measuring what it says it measures.

So A1 now runs T3 like everything else.  It has no material file, which makes it the one
recipe where the request is *all* the developer gets: nothing has been moved into an
attachment, so nothing may be dropped either.  What T3 does here is re-register -- the
same requirement, stated as a person would state it, with the database's own vocabulary
taken out and every value kept.

The cost is one model call per record where there were none (design 10), and A1 stops
being an identity function.  Both are stated in the design notes rather than hidden here.
"""

from __future__ import annotations

from ...common.config import Config
from ...common.journal import Journal
from ...common.llm import Client
from ..basetasks import BaseTask
from ..materials import Built, Contract

CONTRACT = Contract(
    register="requirement",
    keeps="""- Everything the developer needs, because there is no attachment: every rule,
  every threshold, every literal value, and every condition that decides which rows are
  affected. This is the one scenario where nothing has been moved elsewhere.
- The procedure's name and argument list exactly as given above. The argument
  names in it are placeholders: refer to arguments by position, and say what each is for.
- The output format.""",
    drops="""- The database's own vocabulary: every table and column spelled as the schema
  spells it, and every parameter name. Name the business entity instead.
- Every instruction about how to build it -- statement order, joins, cursors, the shape of
  the control flow. Say what must be true when it has run.""",
    notes="- Nothing here is carried by an attachment, so drop no fact. Re-word, do not "
          "remove.",
)


def applicable(base: BaseTask, config: Config) -> str | None:
    return None if base.calls else "no_grading_calls"


def build(base: BaseTask, client: Client, config: Config, journal: Journal) -> Built:
    journal.event("t2_identity", check="no_material", passed=True)
    return Built(materials=[], identity={"check": "no_material", "passed": True},
                 hidden={})
