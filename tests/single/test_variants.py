"""Prompt variants, and the one property that must survive all of them.

Several wordings have to exist at once because the experiment that chooses between them
runs them side by side in separate processes.  The risk that buys is silent drift in the
default, so the first test here is that `full` is byte-for-byte what it was.
"""

from __future__ import annotations

import pytest

from procarena.common.config import Config
from procarena.single import prompts


def test_full_is_the_unchanged_register():
    assert prompts.VARIANTS["full"].register == prompts.REGISTER
    assert prompts.VARIANTS["full"].drops == ""
    assert prompts.VARIANTS["full"].budget is None


def test_the_default_config_selects_full():
    assert Config().prompt_variant == "full"


def test_every_variant_keeps_the_worked_example_and_the_value_rule():
    """Tone may change; "every value stays" may not -- that is what stops a variant
    turning into A3."""
    for name, item in prompts.VARIANTS.items():
        assert "Kiln_Batch" in item.register, name
        assert "Every value stays" in item.register, name


def test_tone_variants_replace_the_ambiguity_rule_rather_than_stack_on_it():
    """"Unambiguous beats short" and "write it the way you would say it" contradict each
    other, so a colloquial variant must not carry both."""
    assert "Unambiguous beats short" in prompts.VARIANTS["T1"].register
    for name in ("T2", "T3", "T2+R1", "T3+R2"):
        assert "Unambiguous beats short" not in prompts.VARIANTS[name].register, name
        assert "the way you would say it out loud" in prompts.VARIANTS[name].register, name


def test_terse_variants_lower_the_budget():
    for name in ("T1", "T3", "T3+R2"):
        assert prompts.VARIANTS[name].budget == 350, name
    for name in ("full", "T2", "R1", "T2+R1"):
        assert prompts.VARIANTS[name].budget is None, name


def test_information_variants_only_add_drops():
    assert prompts.VARIANTS["R1"].register == prompts.REGISTER
    assert "What each argument is for" in prompts.VARIANTS["R1"].drops
    assert "Standard SQL semantics" in prompts.VARIANTS["T3+R2"].drops


def test_an_unknown_variant_fails_loudly_rather_than_silently_using_full():
    with pytest.raises(SystemExit):
        prompts.variant("no-such-variant")


def test_a3_carries_the_requirement_rather_than_deferring_it():
    """A3 is the requirement in full plus corroborating examples.

    It briefly was not: with the rules held back for the examples to supply, A3 scored
    0/10 with every failure `database state differs`.  Examples show outcomes and never
    predicates, so there must be no literal gate here -- the prompt is *supposed* to
    carry every value.
    """
    from procarena.single.recipes import a3

    assert not hasattr(a3, "check_prompt")
    assert "requirement in full" in a3.CONTRACT.keeps
    assert "corroborate" in a3.CONTRACT.keeps
    # and the values must not be listed as something to drop
    assert "literal" not in a3.CONTRACT.drops.lower()
