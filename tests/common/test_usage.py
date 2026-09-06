"""The cache split, over every provider convention it has to survive.

The solver must be pointable at any provider, so these are written as the four usage
blocks the four majors actually send rather than as one normalised shape.  The case that
matters most is Anthropic's: its `input_tokens` counts only what the cache did *not*
supply, so a reader that treats it as the total under-reports the input by exactly the
cached share -- and does so worst on the long conversations where the cache works hardest.
"""

from __future__ import annotations

from procarena.common import usage as usage_module
from procarena.common.config import PRICES, PRO, Rates
from procarena.common.llm import Ledger, Usage


class Block:
    """A provider usage object: attributes, the way an SDK model presents them."""

    def __init__(self, **fields):
        self.__dict__.update(fields)


def test_deepseek_reports_a_hit_miss_partition():
    split = usage_module.split(Block(prompt_tokens=1000, completion_tokens=50,
                                     prompt_cache_hit_tokens=832,
                                     prompt_cache_miss_tokens=168))
    assert (split.input_tokens, split.cached_input_tokens) == (1000, 832)
    assert split.uncached_input_tokens == 168
    assert split.source == "reported"


def test_deepseek_sum_is_authoritative_when_prompt_tokens_is_absent():
    split = usage_module.split(Block(prompt_cache_hit_tokens=90,
                                     prompt_cache_miss_tokens=10))
    assert split.input_tokens == 100
    assert split.cached_input_tokens == 90


def test_openai_reports_a_cached_subset_one_level_down():
    split = usage_module.split(Block(
        prompt_tokens=2048, completion_tokens=12,
        prompt_tokens_details=Block(cached_tokens=1024, cache_write_tokens=0)))
    assert (split.input_tokens, split.cached_input_tokens) == (2048, 1024)
    assert split.uncached_input_tokens == 1024


def test_openai_style_fields_survive_arriving_as_a_dict():
    """A compatible proxy often does not model the vendor extension and passes a dict."""
    split = usage_module.split({"prompt_tokens": 500,
                                "prompt_tokens_details": {"cached_tokens": 400}})
    assert (split.input_tokens, split.cached_input_tokens) == (500, 400)


def test_anthropic_reports_cache_tokens_disjointly_from_the_input():
    """`input_tokens` excludes both cache sides, so the total is the sum of all three."""
    split = usage_module.split(Block(input_tokens=200, output_tokens=40,
                                     cache_read_input_tokens=9000,
                                     cache_creation_input_tokens=800))
    assert split.input_tokens == 10000
    assert split.cached_input_tokens == 9000
    assert split.cache_write_tokens == 800
    assert split.uncached_input_tokens == 200


def test_anthropics_convention_is_read_off_the_field_name_not_the_numbers():
    """A small cache read is the case a size heuristic gets silently wrong.

    9000 cached against 200 input is obviously disjoint; 100 cached against 5000 input is
    not, and guessing from the sizes would fold those 100 tokens into the 5000 and
    under-report the call.
    """
    split = usage_module.split(Block(input_tokens=5000, output_tokens=40,
                                     cache_read_input_tokens=100,
                                     cache_creation_input_tokens=0))
    assert split.input_tokens == 5100
    assert split.uncached_input_tokens == 5000


def test_gemini_reports_a_cached_subset_of_the_prompt():
    split = usage_module.split(Block(prompt_tokens=4000,
                                     cached_content_token_count=3000))
    assert (split.input_tokens, split.cached_input_tokens) == (4000, 3000)
    assert split.source == "reported"


def test_a_silent_provider_is_recorded_as_silent_not_as_a_full_miss():
    split = usage_module.split(Block(prompt_tokens=1000, completion_tokens=10))
    assert split.cached_input_tokens == 0
    assert split.source == "none"


def test_an_assumed_ratio_is_applied_only_when_nothing_was_reported():
    silent = usage_module.split(Block(prompt_tokens=1000), ratio=0.8)
    assert silent.cached_input_tokens == 800
    assert silent.source == "estimated"

    reported = usage_module.split(Block(prompt_tokens=1000,
                                        prompt_cache_hit_tokens=100,
                                        prompt_cache_miss_tokens=900), ratio=0.8)
    assert reported.cached_input_tokens == 100
    assert reported.source == "reported"


def test_a_usage_with_no_block_at_all_is_zero_rather_than_an_error():
    split = usage_module.split(None)
    assert (split.input_tokens, split.cached_input_tokens) == (0, 0)


# --- pricing --------------------------------------------------------------------------

def test_a_cache_hit_is_priced_at_the_hit_rate_and_not_the_miss_rate():
    rates = PRICES[PRO]
    hit = Usage(PRO, "high", 1_000_000, 0, 0.0,
                cached_input_tokens=1_000_000, cache_source="reported")
    miss = Usage(PRO, "high", 1_000_000, 0, 0.0)
    assert hit.cost == rates.cached_input
    assert miss.cost == rates.input
    assert hit.cost < miss.cost


def test_the_three_sides_are_priced_independently():
    model = "test-model"
    PRICES[model] = Rates(input=10.0, output=100.0, cached_input=1.0, cache_write=20.0)
    try:
        usage = Usage(model, "high", 1_000_000, 1_000_000, 0.0,
                      cached_input_tokens=600_000, cache_write_tokens=100_000)
        # 300k miss @10 + 600k hit @1 + 100k write @20 + 1M out @100
        assert round(usage.cost, 6) == round(3.0 + 0.6 + 2.0 + 100.0, 6)
    finally:
        del PRICES[model]


def test_an_unpriced_model_reports_its_tokens_and_no_cost():
    usage = Usage("something-nobody-priced", "high", 5000, 500, 0.0)
    assert usage.cost == 0.0
    assert usage.input_tokens == 5000


# --- the ledger -----------------------------------------------------------------------

def test_the_ledger_keeps_the_cache_split_and_the_widest_context():
    ledger = Ledger()
    for size in (100, 900, 400):
        ledger.add(Usage(PRO, "high", size, 10, 0.0, role="solver",
                         cached_input_tokens=size // 2, cache_source="reported"))
    snapshot = ledger.snapshot()
    assert snapshot["input_tokens"] == 1400
    assert snapshot["cached_input_tokens"] == 700
    assert snapshot["uncached_input_tokens"] == 700
    # The sum is the bill; the maximum is the size. One column would hide the difference.
    assert snapshot["max_input_tokens"] == 900
    assert snapshot["cache_sources"] == {"reported": 3}


def test_wasted_tokens_count_towards_the_total_and_are_itemised():
    """The budget's rule, applied to tokens: recorded, never discounted."""
    ledger = Ledger()
    ledger.add(Usage(PRO, "high", 100, 8000, 0.0, role="solver", wasted=True))
    ledger.add(Usage(PRO, "high", 100, 20, 0.0, role="solver"))
    snapshot = ledger.snapshot()
    assert snapshot["output_tokens"] == 8020
    assert snapshot["wasted"]["output_tokens"] == 8000
    assert snapshot["wasted"]["calls"] == 1
    assert snapshot["by_role"]["solver"]["calls"] == 2


# --- the client's own wiring ------------------------------------------------------------

def _client(ratio: float = 0.0):
    """A `Client` without a network, for the one method that reads a provider response."""
    from procarena.common.config import Config
    from procarena.common.llm import Client
    client = object.__new__(Client)
    client.config = Config(api_key="x", cache_hit_ratio=ratio)
    client.role = "solver"
    return client


def test_the_client_reads_a_deepseek_response_into_a_priced_usage():
    completion = Block(usage=Block(prompt_tokens=10_000, completion_tokens=1_000,
                                   prompt_cache_hit_tokens=9_000,
                                   prompt_cache_miss_tokens=1_000))
    usage = _client()._usage(completion, PRO, "high", 0.0)

    assert usage.input_tokens == 10_000
    assert usage.cached_input_tokens == 9_000
    assert usage.uncached_input_tokens == 1_000
    assert usage.role == "solver" and usage.cache_source == "reported"
    rates = PRICES[PRO]
    assert round(usage.cost, 9) == round(
        (1_000 * rates.input + 9_000 * rates.cached_input
         + 1_000 * rates.output) / 1_000_000, 9)


def test_a_wasted_attempt_is_billed_in_full_and_flagged():
    completion = Block(usage=Block(prompt_tokens=500, completion_tokens=60_000))
    usage = _client()._usage(completion, PRO, "high", 0.0, wasted=True)
    assert usage.wasted and usage.output_tokens == 60_000
    assert usage.cost > 0


def test_the_configured_ratio_reaches_a_silent_provider():
    completion = Block(usage=Block(prompt_tokens=1_000, completion_tokens=10))
    assert _client(ratio=0.5)._usage(completion, PRO, "high", 0.0).cached_input_tokens == 500
    assert _client()._usage(completion, PRO, "high", 0.0).cached_input_tokens == 0
