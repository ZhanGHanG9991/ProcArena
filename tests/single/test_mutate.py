"""The B3 mutation engine.

The design ties B3 to the gold by `unmutate(buggy, mutations) == modified_plsql`, so the
property under test is reversibility -- not which rules fired.  Which rules fired is
decided against the live server by the recipe, and no unit test can stand in for that.
"""

from __future__ import annotations

import random

import pytest

from procarena.single import mutate

GOLD = ('CREATE OR REPLACE PROCEDURE sp(para_id integer, para_name text) '
        'LANGUAGE plpgsql AS $$ DECLARE total integer; BEGIN total := 0; '
        'UPDATE "A" SET "x" = 1 WHERE "id" < para_id; '
        'IF para_id > 10 THEN DELETE FROM "A" WHERE "n" = para_name; END IF; END; $$;')


@pytest.mark.parametrize("family", ["syntax", "semantic"])
@pytest.mark.parametrize("seed", range(6))
def test_a_draw_is_exactly_reversible(family, seed):
    draw = mutate.draw(GOLD, family, 4, random.Random(seed), ["para_id", "para_name"])
    assert draw.mutations
    assert draw.text != GOLD
    assert mutate.unmutate(draw.text, draw.mutations) == GOLD


@pytest.mark.parametrize("seed", range(6))
def test_two_stacked_draws_reverse_in_order(seed):
    """Semantic first, then syntax on top -- which is the order the recipe applies them."""
    semantic = mutate.draw(GOLD, "semantic", 3, random.Random(f"s{seed}"),
                           ["para_id", "para_name"])
    syntax = mutate.draw(semantic.text, "syntax", 4, random.Random(f"y{seed}"))
    restored = mutate.unmutate(syntax.text, syntax.mutations)
    assert restored == semantic.text
    assert mutate.unmutate(restored, semantic.mutations) == GOLD


def test_a_draw_is_deterministic_in_its_seed():
    left = mutate.draw(GOLD, "syntax", 4, random.Random(11))
    right = mutate.draw(GOLD, "syntax", 4, random.Random(11))
    assert left.text == right.text


def test_mutations_do_not_overlap():
    draw = mutate.draw(GOLD, "semantic", 6, random.Random(3), ["para_id", "para_name"])
    spans = sorted((item.start, item.end) for item in draw.mutations)
    for (_, end), (start, _) in zip(spans, spans[1:]):
        assert end <= start


def test_one_rule_fires_at_most_once_per_draw():
    draw = mutate.draw(GOLD, "syntax", 6, random.Random(5))
    rules = [item.rule for item in draw.mutations]
    assert len(rules) == len(set(rules))


def test_the_create_header_is_never_the_target():
    """Breaking the header makes every defect the same defect."""
    for seed in range(10):
        for family in ("syntax", "semantic"):
            draw = mutate.draw(GOLD, family, 4, random.Random(seed),
                               ["para_id", "para_name"])
            for item in draw.mutations:
                assert item.start > GOLD.index("$$")
