"""The knowledge operators and the per-task draws, offline, on handcrafted fixtures.

`test_pipeline.py` runs the new operators through the whole pipeline against the scripted
fake, which only ever answers "no convention here" -- that pins the reassignment path.
What is pinned here is the *success* path and each gate, against a client scripted per
test, so every mechanical check fires on an input built to trip it.
"""

from __future__ import annotations

import json
from dataclasses import dataclass, field
from types import SimpleNamespace

from procarena.common.config import Config
from procarena.common.llm import Reply, Usage
from procarena.multi import pipeline
from procarena.multi.ops import Fence, Ctx, commonsense, env_contradict, reasoning
from procarena.multi.surfaces import Loaded, whole
from procarena.multi.units import Unit
from procarena.single.carve import Span

GOLD = """CREATE OR REPLACE PROCEDURE sp(para_id integer) LANGUAGE plpgsql AS $$
BEGIN
    UPDATE accounts SET balance = balance - 25 WHERE acct_id = para_id;
    INSERT INTO ledger (entry_id, amount) VALUES (para_id, 25);
END;
$$;"""

SCHEMA = ("database schema :\n"
          "table accounts , columns = [ acct_id ( integer | primary key ) , "
          "balance ( numeric ) ]\n"
          "table ledger , columns = [ entry_id ( integer ) , amount ( numeric ) ]\n"
          "foreign keys : None")


class Scripted:
    """Returns queued JSON payloads, in order."""

    def __init__(self, *payloads):
        self.queue = list(payloads)
        self.prompts = []

    def complete(self, prompt, *, model=None, effort="high", label=""):
        self.prompts.append((label, prompt))
        payload = self.queue.pop(0)
        return Reply(json.dumps(payload),
                     Usage(model or "scripted", effort, 10, 10, 0.0))


@dataclass
class Journal:
    events: list = field(default_factory=list)

    def call(self, *args, **kw):
        pass

    def event(self, name, **kw):
        self.events.append((name, kw))


def _task(task_id="postgres_a1_000"):
    return SimpleNamespace(task_id=task_id, gold_plsql=GOLD,
                           db_context={"schema_text": SCHEMA})


def _profile(**overrides):
    base = dict(scenario="a1", surfaces=("prompt",), jargon_surface="prompt",
                contradiction_surface="prompt", jargon_kinds=("requirement",),
                register="requirement", notes="",
                knowledge_kinds=("jargon", "commonsense", "reasoning"),
                env_contradiction=True)
    base.update(overrides)
    return SimpleNamespace(**base)


def _ctx(client, **config_overrides):
    config = Config.from_env()
    for name, value in config_overrides.items():
        setattr(config, name, value)
    return Ctx(client=client, config=config, journal=Journal(), task=_task())


def _surface(text):
    loaded = Loaded({"prompt": whole("prompt", text, "prompt")})
    return loaded, loaded["prompt"]


def _unit(surface, needle, uid="requirement:1", kind="requirement", label="req 1"):
    start = surface.text.index(needle)
    return Unit(uid, "prompt", Span(start, start + len(needle), kind), kind, label)


# --- the draws --------------------------------------------------------------------------

def test_knowledge_draw_is_deterministic_and_conserves_the_budget():
    config = Config.from_env()
    profile = _profile()
    task = _task()
    one = pipeline.sample_knowledge({"jargon": 2, "mask": 1, "contradiction": 1},
                                    task, config, profile)
    two = pipeline.sample_knowledge({"jargon": 2, "mask": 1, "contradiction": 1},
                                    task, config, profile)
    assert one == two
    assert one["jargon"] + one["commonsense"] + one["reasoning"] == 2
    assert one["mask"] == 1 and one["contradiction"] == 1


def test_knowledge_draw_respects_caps_and_weights():
    config = Config.from_env()
    config.knowledge_mix = "0:1:1"
    counts = pipeline.sample_knowledge({"jargon": 5}, _task(), config, _profile())
    assert counts["commonsense"] == 1 and counts["reasoning"] == 1   # the caps
    assert counts["jargon"] == 3                                     # the overflow


def test_knowledge_draw_leaves_restricted_profiles_alone():
    config = Config.from_env()
    counts = pipeline.sample_knowledge(
        {"jargon": 3}, _task(), config, _profile(knowledge_kinds=("jargon",)))
    assert counts == {"jargon": 3, "commonsense": 0, "reasoning": 0}


def test_contradiction_draw_is_forcible_and_gated():
    config = Config.from_env()
    config.contradiction_kind = "env_schema"
    counts = pipeline.sample_contradiction({"contradiction": 1}, _task(), config,
                                           _profile())
    assert counts == {"contradiction": 0, "env_contradiction": 1}

    config.contradiction_kind = "requirement"
    counts = pipeline.sample_contradiction({"contradiction": 1}, _task(), config,
                                           _profile())
    assert counts == {"contradiction": 1, "env_contradiction": 0}

    config.contradiction_kind = ""
    counts = pipeline.sample_contradiction({"contradiction": 1}, _task(), config,
                                           _profile(env_contradiction=False))
    assert counts == {"contradiction": 1, "env_contradiction": 0}


# --- commonsense ------------------------------------------------------------------------

PROMPT_CS = """Compute interest for the accounts table.

1. Each billing month counts 30 days when prorating the charge on accounts.

2. Write one ledger row per charge.

Implement this as a stored procedure named `sp`.
"""


def _cs_reply(replacement):
    return {"conventions": [{
        "unit": "U1", "concept": "standard billing month",
        "replacement": replacement,
        "key": "how long does a billing month count?",
        "aliases": ["billing month length"],
        "answer": "A billing month counts 30 days."}]}


def test_commonsense_compresses_and_records():
    good = ("1. Prorate the charge on accounts per the standard billing month.")
    client = Scripted(_cs_reply(good), {"meaning": "a standard billing month is 30 days"})
    loaded, surface = _surface(PROMPT_CS)
    unit = _unit(surface, "1. Each billing month counts 30 days when prorating the "
                          "charge on accounts.")
    result = commonsense.run(loaded, {"prompt": [unit]}, 1, Fence(), _profile(),
                             _ctx(client))
    assert result.ok, (result.status, result.detail)
    assert len(result.edits) == 1 and len(result.entries) == 1
    entry = result.entries[0]
    assert entry.op == "commonsense"
    assert "30" not in result.edits[0].replacement
    assert "standard billing month" in result.edits[0].replacement
    assert entry.restores["concept"] == "standard billing month"
    assert "standard billing month" in entry.aliases

    perturbed = {"prompt": surface.text.replace(unit.text(surface), good)}
    assert commonsense.verify(perturbed, result.entries, _task()) == ""


def test_commonsense_rejects_a_replacement_that_keeps_the_value():
    bad = "1. Prorate over 30 days per the standard billing month on accounts."
    client = Scripted(_cs_reply(bad))
    loaded, surface = _surface(PROMPT_CS)
    unit = _unit(surface, "1. Each billing month counts 30 days when prorating the "
                          "charge on accounts.")
    result = commonsense.run(loaded, {"prompt": [unit]}, 1, Fence(), _profile(),
                             _ctx(client))
    assert result.status == "commonsense_not_common"
    # The convention here carries a value, so the value is the whole of the evidence:
    # moving every other word around while 30 stays on the page compresses nothing.
    assert "still spells out the convention" in result.detail


def test_commonsense_rejects_a_dropped_anchor():
    bad = "1. Prorate the charge per the standard billing month."   # `accounts` gone
    client = Scripted(_cs_reply(bad))
    loaded, surface = _surface(PROMPT_CS)
    unit = _unit(surface, "1. Each billing month counts 30 days when prorating the "
                          "charge on accounts.")
    result = commonsense.run(loaded, {"prompt": [unit]}, 1, Fence(), _profile(),
                             _ctx(client))
    assert result.status == "commonsense_not_common"
    assert "accounts" in result.detail


def test_commonsense_probe_rejects_an_undecodable_convention():
    good = "1. Prorate the charge on accounts per the standard billing month."
    client = Scripted(_cs_reply(good), {"meaning": "unknown"})
    loaded, surface = _surface(PROMPT_CS)
    unit = _unit(surface, "1. Each billing month counts 30 days when prorating the "
                          "charge on accounts.")
    result = commonsense.run(loaded, {"prompt": [unit]}, 1, Fence(), _profile(),
                             _ctx(client))
    assert result.status == "commonsense_not_common"
    assert "common knowledge" in result.detail


def test_commonsense_empty_choice_is_a_reassignment_status():
    client = Scripted({"conventions": []})
    loaded, surface = _surface(PROMPT_CS)
    unit = _unit(surface, "2. Write one ledger row per charge.")
    result = commonsense.run(loaded, {"prompt": [unit]}, 1, Fence(), _profile(),
                             _ctx(client))
    assert result.status == "knowledge_kind_unavailable"


# --- reasoning --------------------------------------------------------------------------

PROMPT_R = """Transfers between accounts.

1. Insert a debit row into ledger, insert a matching credit row into ledger, and on any
failure roll back both so the ledger still balances.

2. Report the outcome.

Implement this as a stored procedure named `sp`.
"""


def _r_reply(replacement, invariant="the ledger must balance after every transfer"):
    return {"invariants": [{
        "unit": "U1", "invariant": invariant,
        "replacement": replacement,
        "key": "what exactly must happen to the ledger on a transfer?",
        "aliases": ["transfer bookkeeping"],
        "answer": "Insert a debit row and a matching credit row into ledger; on any "
                  "failure roll back both."}]}


def test_reasoning_compresses_and_records():
    good = ("1. After every transfer the ledger must balance after every transfer "
            "requires: keep ledger consistent.")
    good = "1. Whatever happens, the ledger must balance after every transfer."
    client = Scripted(
        _r_reply(good),
        {"behaviour": "insert a debit row and a credit row into ledger, and roll back "
                      "both when either insert fails"})
    loaded, surface = _surface(PROMPT_R)
    unit = _unit(surface, "1. Insert a debit row into ledger, insert a matching credit "
                          "row into ledger, and on any\nfailure roll back both so the "
                          "ledger still balances.")
    result = reasoning.run(loaded, {"prompt": [unit]}, 1, Fence(), _profile(),
                           _ctx(client))
    assert result.ok, (result.status, result.detail)
    entry = result.entries[0]
    assert entry.op == "reasoning"
    assert entry.restores["invariant"]
    assert "debit" not in result.edits[0].replacement

    perturbed = {"prompt": surface.text.replace(unit.text(surface), good)}
    assert reasoning.verify(perturbed, result.entries, _task()) == ""


def test_reasoning_rejects_a_replacement_without_its_invariant():
    client = Scripted(_r_reply("1. Keep the ledger consistent."))
    loaded, surface = _surface(PROMPT_R)
    unit = _unit(surface, "1. Insert a debit row into ledger, insert a matching credit "
                          "row into ledger, and on any\nfailure roll back both so the "
                          "ledger still balances.")
    result = reasoning.run(loaded, {"prompt": [unit]}, 1, Fence(), _profile(),
                           _ctx(client))
    assert result.status == "reasoning_not_derivable"
    assert "invariant" in result.detail


def test_reasoning_probe_rejects_an_underivable_rule():
    good = "1. Whatever happens, the ledger must balance after every transfer."
    client = Scripted(_r_reply(good), {"behaviour": "unclear"})
    loaded, surface = _surface(PROMPT_R)
    unit = _unit(surface, "1. Insert a debit row into ledger, insert a matching credit "
                          "row into ledger, and on any\nfailure roll back both so the "
                          "ledger still balances.")
    result = reasoning.run(loaded, {"prompt": [unit]}, 1, Fence(), _profile(),
                           _ctx(client))
    assert result.status == "reasoning_not_derivable"


# --- environment contradiction ----------------------------------------------------------

PROMPT_E = """Adjust balances in the accounts table.

1. Read the current balance from accounts.

2. Write one ledger row per adjustment.

Implement this as a stored procedure named `sp`.
"""


def _e_reply(fake="acct_registry"):
    return {"fake_name": fake,
            "key": f"the schema has no {fake} -- what does it refer to?",
            "aliases": [fake],
            "answer": f"There is no {fake}; the requirement means the accounts table."}


def test_env_contradiction_renames_every_reference():
    client = Scripted(_e_reply())
    loaded, surface = _surface(PROMPT_E)
    result = env_contradict.run(loaded, {"prompt": []}, 1, Fence(), _profile(),
                                _ctx(client))
    assert result.ok, (result.status, result.detail)
    entry = result.entries[0]
    assert entry.op == "env_contradiction" and entry.kind == "schema"
    assert entry.truthful_side == "schema" and len(entry.sides) == 2

    real = entry.restores["text"]
    from procarena.common.edits import apply as apply_edits
    perturbed = apply_edits(surface.text, list(result.edits))
    assert "acct_registry" in perturbed
    assert real not in perturbed
    assert len(result.edits) == entry.restores["occurrences"]

    assert env_contradict.verify({"prompt": perturbed}, result.entries, _task()) == ""
    # And the postcondition actually bites: put the real name back.
    assert "still readable" in env_contradict.verify(
        {"prompt": perturbed + f"\nSee {real}."}, result.entries, _task())


def test_env_contradiction_rejects_an_existing_name():
    client = Scripted(_e_reply(fake="ledger"))
    loaded, surface = _surface(PROMPT_E)
    result = env_contradict.run(loaded, {"prompt": []}, 1, Fence(), _profile(),
                                _ctx(client))
    assert result.status == "env_name_exists"


def test_env_contradiction_needs_a_reference_to_rename():
    client = Scripted()
    loaded, surface = _surface("Do the thing.\n\nImplement `sp`.\n")
    result = env_contradict.run(loaded, {"prompt": []}, 1, Fence(), _profile(),
                                _ctx(client))
    assert result.status == "env_no_real_reference"


# --- the two predicates the S/R operators judge a rewrite by -----------------------

def test_restates_accepts_a_reworded_claim_and_rejects_an_unrelated_one():
    """Implementation 13.4's rule, applied to the two operators it was never applied to.

    43 of reasoning's 65 failures on the delivered corpus were the model stating an
    invariant in one field and expressing it with a different connective in the other.
    That is one claim and two strings, and a substring test cannot tell it from deletion.
    """
    from procarena.multi.ops.common import restates

    claim = "the two balances always sum to the same total"
    assert restates(claim, "The two balances must always sum to the same running total.")
    assert restates(claim, "Whatever happens, those balances sum to one unchanging total.")
    assert not restates(claim, "Adjust the affected rows as required.")
    assert not restates(claim, "Delete every restaurant rated above 150.")


def test_restates_holds_a_short_claim_to_what_it_has():
    from procarena.multi.ops.common import restates

    assert restates("half-open interval", "treated as a half-open interval")
    assert not restates("half-open interval", "compared as ordinary text")


def test_compressed_still_demands_the_value_when_there_is_one():
    """The relaxation is for value-less conventions only, and must not leak."""
    from procarena.multi.ops.common import compressed

    original = "Each billing month counts 30 days when prorating the charge."
    assert not compressed(original,
                          "Prorate over 30 days per the standard billing month.", {"30"})
    assert compressed(original,
                      "Prorate per the standard billing month.", {"30"})


def test_compressed_accepts_a_longer_rewrite_of_a_value_less_convention():
    """Naming a convention is routinely longer than stating it -- length alone is the
    wrong test, and was the second largest source of drops in these two operators."""
    from procarena.multi.ops.common import compressed

    original = "rows whose rating is greater than 200, not including 200 itself"
    longer = "rows rated above 200 under the strict greater-than comparison rule"
    assert len(longer) >= len(original)
    assert compressed(original, longer, set())
    assert not compressed(original, original, set())


def test_compressed_against_ignores_literals_the_convention_never_claimed():
    """The scoping bug that cost the commonsense operator most of its yield on prose.

    A B1 ticket sentence carries project-specific literals alongside the convention being
    compressed.  Asking whether *the passage* lost a value rejects a rewrite that
    correctly removed the convention and correctly kept the data -- 10 of b1's 13
    commonsense failures.  The question is whether *the convention* is still spelled out.
    """
    from procarena.multi.ops.common import compressed_against

    original = "restaurants rated greater than 200, not including 200 itself, get 'DEFAULT'"
    answer = "'greater than' excludes the boundary value itself"
    assert compressed_against(
        original, "restaurants rated strictly above 200 get 'DEFAULT'", answer)
    assert not compressed_against(
        original,
        "restaurants rated greater than 200 under strict comparison, not including "
        "200 itself, get 'DEFAULT'", answer)


def test_compressed_against_still_demands_the_value_when_the_convention_has_one():
    from procarena.multi.ops.common import compressed_against

    original = "Each billing month counts 30 days when prorating the charge."
    answer = "A billing month counts 30 days."
    assert not compressed_against(
        original, "Prorate over 30 days per the standard billing month.", answer)
    assert compressed_against(
        original, "Prorate per the standard billing month.", answer)
