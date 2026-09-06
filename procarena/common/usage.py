"""Reading one call's token bill out of whatever shape the provider sent it in.

The solver is the thing under test and must be pointable at any provider, so the token
statistics cannot be written against DeepSeek's usage block.  Every major provider reports
prompt caching, none of them report it the same way, and two of the differences change the
arithmetic rather than just the spelling:

| Provider | Fields | Cached tokens are... |
| --- | --- | --- |
| DeepSeek | `prompt_cache_hit_tokens`, `prompt_cache_miss_tokens` | a **partition** of `prompt_tokens` |
| OpenAI (and compatible) | `prompt_tokens_details.cached_tokens`, `.cache_write_tokens` | a **subset** of `prompt_tokens` |
| Anthropic | `cache_read_input_tokens`, `cache_creation_input_tokens` | **disjoint** from `input_tokens` |
| Gemini | `cachedContentTokenCount` | a **subset** of `promptTokenCount` |

Subset versus disjoint is the trap.  Anthropic's `input_tokens` counts only what was not
cached, so a reader that treats it as the total under-reports the input by exactly the
cached share -- and it under-reports it most on the long conversations where the cache is
doing the most work.  Which convention applies is settled by the *field name*, not by the
numbers: inferring it from "do the cached tokens fit inside the reported total" is right
only while the cached share is large, and silently wrong exactly when it is small.  The
arithmetic check stays as a backstop for an unrecognised shape, but it decides nothing a
name already decided.

Nothing here raises.  A provider that reports no cache information at all is a fact about
that provider, recorded as `source="none"`, and priced at the miss rate unless a run has
been given a measured hit ratio to assume (`PROCARENA_CACHE_HIT_RATIO`).
"""

from __future__ import annotations

from dataclasses import dataclass

# Every spelling of "input tokens served from the cache" that a provider reaching this
# code base might use, as (read field, write field, miss field, disjoint).  Order is
# priority order: the first family the object actually carries wins.  `disjoint` says the
# provider's reported input EXCLUDES these tokens, so the true total is the sum rather
# than the larger of the two -- Anthropic is the only one of the four that counts that way.
FAMILIES = (
    # DeepSeek: a hit/miss partition, and the only family that also names the miss side.
    ("prompt_cache_hit_tokens", "", "prompt_cache_miss_tokens", False),
    # Anthropic: read and creation, both counted separately from `input_tokens`.
    ("cache_read_input_tokens", "cache_creation_input_tokens", "", True),
    # Gemini, in both the wire and the SDK spelling.
    ("cached_content_token_count", "", "", False),
    ("cachedContentTokenCount", "", "", False),
)
# OpenAI and every OpenAI-compatible endpoint nest theirs one level down.  A proxy that
# maps Anthropic into this shape also normalises `prompt_tokens` to the full input, so
# nested fields are subsets whatever they are spelled -- the arithmetic backstop covers a
# proxy that gets that wrong.
NESTED = "prompt_tokens_details"
NESTED_FAMILIES = (
    ("cached_tokens", "cache_write_tokens", "", False),
    ("cache_read_input_tokens", "cache_creation_input_tokens", "", False),
)


@dataclass(frozen=True)
class Split:
    """One call's input tokens, divided the way the provider bills them."""

    input_tokens: int          # every prompt token, cached or not
    cached_input_tokens: int   # served from the prefix cache, billed at the hit rate
    cache_write_tokens: int    # stored into the cache, billed at the write rate
    source: str                # reported | estimated | none

    @property
    def uncached_input_tokens(self) -> int:
        return max(0, self.input_tokens - self.cached_input_tokens
                   - self.cache_write_tokens)


def field(holder, name: str):
    """One field, whether the provider handed back an object or a plain dict.

    The SDK models its own usage block, an OpenAI-compatible proxy often does not model
    the vendor extensions and leaves them in `model_extra`, and a hand-rolled client may
    pass a dict straight through.  All three are the same question.
    """
    if holder is None or not name:
        return None
    if isinstance(holder, dict):
        return holder.get(name)
    value = getattr(holder, name, None)
    if value is None:
        extra = getattr(holder, "model_extra", None)
        if isinstance(extra, dict):
            value = extra.get(name)
    return value


def _count(holder, name: str) -> int | None:
    value = field(holder, name)
    if value is None:
        return None
    try:
        return max(0, int(value))
    except (TypeError, ValueError):
        return None


def split(usage, *, ratio: float = 0.0) -> Split:
    """The cache split of one provider usage block.

    `ratio` is the assumed cache-hit share, used only when the provider reported nothing.
    """
    total = _count(usage, "prompt_tokens")
    if total is None:
        total = _count(usage, "input_tokens") or 0

    for family in FAMILIES:
        found = _read(usage, *family, total)
        if found is not None:
            return found

    details = field(usage, NESTED)
    for family in NESTED_FAMILIES:
        found = _read(details, *family, total)
        if found is not None:
            return found

    if ratio > 0 and total:
        return Split(total, min(total, int(round(total * ratio))), 0, "estimated")
    return Split(total, 0, 0, "none")


def _read(holder, read_name: str, write_name: str, miss_name: str, disjoint: bool,
          total: int) -> Split | None:
    cached = _count(holder, read_name)
    if cached is None:
        return None
    written = _count(holder, write_name) or 0
    miss = _count(holder, miss_name)

    if miss is not None and cached + miss > total:
        # DeepSeek names both sides, so their sum is authoritative even when the provider
        # left `prompt_tokens` off the block entirely.
        total = cached + miss
    elif disjoint or cached + written > total:
        # The reported input excludes what the cache supplied, so the true total is the
        # sum rather than the larger of the two.  Decided by the field name; the size
        # comparison is only the backstop for a shape nobody recognised.
        total = total + cached + written

    return Split(total, min(cached, total), min(written, max(0, total - cached)),
                 "reported")
