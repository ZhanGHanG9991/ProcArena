"""The model client, and the accounting that makes a run's bill reconstructible.

A stage names a model and nothing else -- `model="ds-flash"`, `model="solver-pro"` -- and the
endpoint, key and protocol come from `common/models.py` keyed by that alias.  One Client
therefore serves every model a run touches, which is what lets S3 screen on one provider
while S1 builds on another.  A name the registry does not know still reaches the run's own
configured provider as a raw model id, which is what every pre-registry command line did.

Five behaviours here are not obvious and are load-bearing:

* **max_tokens is an output *budget*, not an answer-size hint.**  With thinking enabled
  reasoning spends the same budget as the content, so a content-sized cap truncates
  mid-reasoning and returns HTTP 200 with empty content -- deterministically for that
  prompt, so every retry re-pays the full reasoning bill for nothing.  Empty content is
  therefore raised with `finish_reason` and the reasoning length attached, which are
  exactly the two facts that separate "raise the budget" from "the provider hiccuped".
* **The in-flight cap belongs to the account, not to the worker pool.**  Workers are
  sized for latency; DEEPSEEK_MAX_INFLIGHT is sized for the provider quota.  A semaphore
  here keeps the two independent.
* **The cache key includes the effort.**  The same prompt at `low` and at `high` is two
  different questions, and S4 asks exactly that question twice when it escalates.  It
  includes the alias too, or two models would answer from each other's cache.
* **Usage records the alias, not the vendor's model id.**  The same weights are often
  reachable under different ids behind different gateways, and the report should say
  which route a run actually paid for, not merely which weights.
* **An input token's price depends on whether the provider had it cached.**  A hit costs
  a tenth of a miss, and a multi-turn episode re-sends a growing prefix on every turn, so
  a single input rate overstates the bill of the exact thing this benchmark measures.
  Every `Usage` is therefore built through `common/usage.py`, which normalises four
  providers' incompatible spellings of the same split into one shape.
"""

from __future__ import annotations

import hashlib
import json
import os
import random
import threading
import time
from dataclasses import dataclass, field
from pathlib import Path

import openai

try:  # openai>=3 vendors httpx under this name; older releases use plain httpx.
    import httpx2 as httpx
except ImportError:  # pragma: no cover - depends on the installed openai major
    import httpx

from . import models
from . import usage as usage_module
from .config import CACHE, PRICES, Config, Rates, rates_for


@dataclass(frozen=True)
class Usage:
    """One call's token bill.

    `input_tokens` is every prompt token the provider read, cached or not, so it is always
    the number to sum when the question is "how big was the input".  What it cost is a
    different question, because a cache hit is an order of magnitude cheaper than a miss,
    and `cost` below is the only place that distinction is applied.
    """

    model: str
    effort: str
    input_tokens: int
    output_tokens: int
    seconds: float
    cached: bool = False
    # Which side of the episode spent this. Empty for every builder stage, which has only
    # one side; the episode has two, and charging the simulator's tokens to the solver
    # would make a solver that asks more questions look more expensive at the API.
    role: str = ""
    # The cache split, normalised out of the provider's own spelling by common/usage.py.
    # Both are subsets of `input_tokens`.
    cached_input_tokens: int = 0
    cache_write_tokens: int = 0
    cache_source: str = "none"    # reported | estimated | none
    # A billed attempt that produced nothing usable -- the truncated-mid-reasoning empty
    # reply, which bills its whole reasoning budget and is then retried. Real spend, so it
    # counts towards every total; itemised so it is visible rather than absorbed.
    wasted: bool = False

    @property
    def uncached_input_tokens(self) -> int:
        return max(0, self.input_tokens - self.cached_input_tokens
                   - self.cache_write_tokens)

    def rates(self) -> Rates:
        """This model's price card: the registry line's own, else the shipped table.

        A registry line carries `price_in`/`price_out`, so a model reached through a
        gateway can be priced without editing code.  It names no cache-hit rate, and the
        absence is taken literally rather than as "free": a hit is billed at the miss rate,
        which keeps the reported cost an honest upper bound for the same reason
        `CACHE_HIT_RATIO` defaults to zero.
        """
        spec = models.resolve(self.model)
        if spec is not None and spec.price:
            miss, out = spec.price
            return Rates(input=miss, output=out, cached_input=miss)
        if self.model in PRICES:
            return rates_for(self.model)
        return rates_for(spec.model_id if spec else self.model)

    @property
    def cost(self) -> float:
        rates = self.rates()
        return (self.uncached_input_tokens * rates.input
                + self.cached_input_tokens * rates.cached_input
                + self.cache_write_tokens * rates.write
                + self.output_tokens * rates.output) / 1_000_000


def _slot() -> dict:
    return {"calls": 0, "wasted_calls": 0, "input_tokens": 0, "output_tokens": 0,
            "cached_input_tokens": 0, "cache_write_tokens": 0, "cost": 0.0,
            "max_input_tokens": 0}


def _accumulate(slot: dict, usage: Usage) -> None:
    slot["calls"] += 1
    slot["wasted_calls"] += int(usage.wasted)
    slot["input_tokens"] += usage.input_tokens
    slot["output_tokens"] += usage.output_tokens
    slot["cached_input_tokens"] += usage.cached_input_tokens
    slot["cache_write_tokens"] += usage.cache_write_tokens
    slot["cost"] += usage.cost
    # The largest single context this slot ever sent.  A multi-turn episode re-sends its
    # whole transcript every turn, so the *sum* of input tokens is the bill and this is
    # the size -- two numbers that a single column would conflate.
    slot["max_input_tokens"] = max(slot["max_input_tokens"], usage.input_tokens)


def _render(slot: dict) -> dict:
    return {"calls": slot["calls"],
            "wasted_calls": slot["wasted_calls"],
            "input_tokens": slot["input_tokens"],
            "output_tokens": slot["output_tokens"],
            "cached_input_tokens": slot["cached_input_tokens"],
            "cache_write_tokens": slot["cache_write_tokens"],
            "uncached_input_tokens": max(0, slot["input_tokens"]
                                         - slot["cached_input_tokens"]
                                         - slot["cache_write_tokens"]),
            "max_input_tokens": slot["max_input_tokens"],
            "cost_usd": round(slot["cost"], 4)}


@dataclass
class Ledger:
    """Running token/cost total, safe to update from several worker threads.

    One of these per *run* is what the manifest reports; one per *task* is what makes a
    per-task token statistic possible at all, because a difference taken across one task's
    lifetime on a shared ledger measures the whole worker pool instead (common/journal.py).
    Same class, two lifetimes, and the second is the one the episode record uses.
    """

    calls: int = 0
    input_tokens: int = 0
    output_tokens: int = 0
    cached_input_tokens: int = 0
    cache_write_tokens: int = 0
    max_input_tokens: int = 0
    seconds: float = 0.0
    cost: float = 0.0
    by_model: dict = field(default_factory=dict)
    by_role: dict = field(default_factory=dict)
    # Spend that bought nothing, itemised rather than discounted -- the same rule the
    # action budget applies to a gated ask (episode/budget.py).
    wasted: dict = field(default_factory=_slot)
    # How the cache split was arrived at, over every call: reported by the provider,
    # estimated from a configured ratio, or unavailable.
    cache_sources: dict = field(default_factory=dict)
    _lock: threading.Lock = field(default_factory=threading.Lock, repr=False)

    def add(self, usage: Usage) -> None:
        with self._lock:
            self.calls += 1
            self.input_tokens += usage.input_tokens
            self.output_tokens += usage.output_tokens
            self.cached_input_tokens += usage.cached_input_tokens
            self.cache_write_tokens += usage.cache_write_tokens
            self.max_input_tokens = max(self.max_input_tokens, usage.input_tokens)
            self.seconds += usage.seconds
            self.cost += usage.cost
            _accumulate(self.by_model.setdefault(
                f"{usage.model}/{usage.effort}", _slot()), usage)
            if usage.role:
                _accumulate(self.by_role.setdefault(usage.role, _slot()), usage)
            if usage.wasted:
                _accumulate(self.wasted, usage)
            self.cache_sources[usage.cache_source] = (
                self.cache_sources.get(usage.cache_source, 0) + 1)

    def snapshot(self) -> dict:
        with self._lock:
            return {
                "calls": self.calls,
                "input_tokens": self.input_tokens,
                "output_tokens": self.output_tokens,
                "cached_input_tokens": self.cached_input_tokens,
                "cache_write_tokens": self.cache_write_tokens,
                "uncached_input_tokens": max(0, self.input_tokens
                                             - self.cached_input_tokens
                                             - self.cache_write_tokens),
                "max_input_tokens": self.max_input_tokens,
                "model_seconds": round(self.seconds, 1),
                "cost_usd": round(self.cost, 4),
                "by_model": {key: _render(value)
                             for key, value in self.by_model.items()},
                "by_role": {key: _render(value)
                            for key, value in self.by_role.items()},
                "wasted": _render(self.wasted),
                "cache_sources": dict(self.cache_sources),
            }


class ProviderError(RuntimeError):
    """The provider could not be made to answer; the record drops as `provider_error`.

    `wasted` carries the usage of any attempt that was billed and produced nothing, so a
    task that failed after five truncated retries reports the tokens it burned rather than
    reporting none at all -- which is exactly the case where the bill is worst.
    """

    def __init__(self, message: str, wasted: list | None = None) -> None:
        super().__init__(message)
        self.wasted = list(wasted or [])


@dataclass
class Reply:
    text: str
    usage: Usage
    wasted: list = field(default_factory=list)   # billed attempts that produced nothing


@dataclass
class ToolCall:
    """One tool the model asked for, with its arguments still as the model wrote them."""

    id: str
    name: str
    arguments: str          # raw JSON text; the tool layer parses and validates it
    # Provider-specific keys that came back on the call and have to go back unchanged.
    # Some path-routed gateways put a `signature` here and reject the next turn with
    # "上一轮模型对话中返回的signature字段必须按原样回传" if it is missing -- which made
    # every one of 940 multi-turn episodes fail, while single-turn (one call, no replay)
    # was unaffected.  Kept as an opaque bag: the harness never reads it, only echoes it.
    extra: dict = field(default_factory=dict)


@dataclass
class Turn:
    """One assistant turn of a tool-using conversation."""

    text: str
    tool_calls: list = field(default_factory=list)
    usage: Usage = None                       # type: ignore[assignment]
    finish_reason: str = ""
    raw: dict = field(default_factory=dict)   # the assistant message, to append verbatim
    wasted: list = field(default_factory=list)   # billed attempts that produced nothing


@dataclass
class _Answer:
    """One provider reply, normalised across protocols before the Client sees it.

    `usage` is the provider's own usage block, handed on untouched so `common/usage.py`
    can read the cache split in whatever spelling that provider used -- normalising it
    here would mean teaching two transports what that module already knows.  The field is
    named to match a completion's, so an `_Answer` reaches `Client._usage` the same way a
    raw completion does and that seam stays testable with either.
    """

    text: str = ""
    calls: list = field(default_factory=list)
    finish_reason: str = ""
    reasoning_chars: int = 0
    usage: object = None


_RAW_TOOL_SEP = "<｜tool▁sep｜>"
_RAW_TOOL_END = "<｜tool▁call▁end｜>"


def _clean_raw_tool_arguments(arguments: str) -> str:
    """Keep the first complete JSON value, dropping fences/native-token debris."""
    raw = arguments.strip()
    if raw.startswith("```"):
        _, newline, raw = raw.partition("\n")
        if not newline:
            return arguments.strip()
        raw = raw.lstrip()
    try:
        _, end = json.JSONDecoder().raw_decode(raw)
    except json.JSONDecodeError:
        return arguments.strip()
    return raw[:end].rstrip()


def _infer_raw_tool(arguments: str, tools: list) -> str:
    """Return the one tool whose JSON schema accepts these object keys, else ``""``."""
    try:
        payload = json.loads(arguments)
    except (TypeError, json.JSONDecodeError):
        return ""
    if not isinstance(payload, dict):
        return ""
    keys = set(payload)
    matches = []
    for item in tools or []:
        function = item.get("function") or {}
        parameters = function.get("parameters") or {}
        properties = set((parameters.get("properties") or {}).keys())
        required = set(parameters.get("required") or [])
        if required <= keys <= properties:
            matches.append(function.get("name", ""))
    return matches[0] if len(matches) == 1 else ""


def _raw_text_tool_calls(content: str, tools: list | None = None) -> tuple[str, list]:
    """Recover tool calls that some gateways leave in a model's text.

    Some deployments accept structured tools, but their gateway does not
    translate the model's native tool delimiters back into `message.tool_calls`.  A call
    therefore arrives as ordinary content such as::

        <｜tool▁sep｜>get_schema
        ```json
        {}
        ```<｜tool▁call▁end｜><｜tool▁calls▁end｜>

    Treat only that exact delimiter as a fallback.  Native OpenAI tool calls always win
    at the call site, and malformed/incomplete tagged text is returned untouched rather
    than guessed at.
    """
    first = content.find(_RAW_TOOL_SEP)
    # R1 occasionally corrupts or omits the opening delimiter/name while retaining the
    # fenced arguments and both closing delimiters.  Recover that form only when the
    # arguments match exactly one of the tool schemas supplied on this request.  This is
    # deliberately incapable of guessing `{}` (get_schema vs reset_scratch).
    if first < 0:
        if _RAW_TOOL_END not in content:
            return content, []
        before, _, _ = content.partition(_RAW_TOOL_END)
        fence = before.rfind("```json")
        if fence < 0:
            return content, []
        arguments = _clean_raw_tool_arguments(
            before[fence + len("```json"):])
        name = _infer_raw_tool(arguments, tools or [])
        if not name:
            return content, []
        return before[:fence].strip(), [ToolCall("call_text_0", name, arguments)]

    calls = []
    for index, chunk in enumerate(content[first:].split(_RAW_TOOL_SEP)[1:]):
        body, end, _ = chunk.partition(_RAW_TOOL_END)
        if not end:
            return content, []
        name, newline, arguments = body.strip().partition("\n")
        if not name or not newline:
            return content, []
        arguments = _clean_raw_tool_arguments(arguments)
        calls.append(ToolCall(f"call_text_{index}", name.strip(), arguments))
    return content[:first].strip(), calls


class _OpenAITransport:
    """Chat Completions, which every `openai`-protocol route speaks."""

    def __init__(self, spec, timeout: float) -> None:
        self.spec = spec
        # trust_env=False: the machine's HTTP(S)_PROXY is not on the path to these
        # endpoints and routing through it is what produced the connection storms in the
        # legacy runs.
        self._client = openai.OpenAI(
            api_key=spec.api_key,
            base_url=spec.base_url,
            http_client=httpx.Client(trust_env=False, timeout=timeout),
        )

    def ask(self, *, messages: list, tools: list, effort: str, max_tokens: int,
            timeout: float, tool_choice: str) -> _Answer:
        strip = self.spec.strip
        kwargs = {
            "model": self.spec.model_id,
            "messages": messages,
            "stream": False,
            "timeout": timeout,
            "max_tokens": max_tokens,
        }
        if "reasoning_effort" not in strip:
            kwargs["reasoning_effort"] = effort
        if "thinking" not in strip:
            # Sent explicitly rather than left to the server default, which is per-model
            # and has changed under us before.
            kwargs["extra_body"] = {"thinking": {"type": "enabled"}}
        if tools:
            kwargs["tools"] = tools
            kwargs["tool_choice"] = tool_choice
        completion = self._client.chat.completions.create(**kwargs)

        choice = completion.choices[0]
        message = choice.message
        content = message.content or ""
        calls = []
        for index, item in enumerate(message.tool_calls or []):
            known = {"id", "type", "function", "index"}
            dumped = item.model_dump() if hasattr(item, "model_dump") else {}
            # An empty id is gemini's; the id only has to match this conversation's tool
            # result back to its call, so synthesising one is safe and other providers,
            # which always send one, are untouched.
            calls.append(ToolCall(item.id or f"call_{index}", item.function.name,
                                  item.function.arguments,
                                  {k: v for k, v in dumped.items()
                                   if k not in known and v is not None}))
        if not calls:
            content, calls = _raw_text_tool_calls(content, tools)
        raw = getattr(completion, "usage", None)
        return _Answer(
            text=content,
            calls=calls,
            finish_reason="tool_calls" if calls else (choice.finish_reason or ""),
            reasoning_chars=len(getattr(message, "reasoning_content", "") or ""),
            usage=raw,
        )


class _AnthropicTransport:
    """Anthropic Messages, for a route whose endpoint speaks that protocol instead.

    The rest of ProcArena speaks OpenAI shapes -- `episode/runner.py` appends the assistant
    turn and its `{"role": "tool", ...}` results straight back onto its message list -- so
    the translation lives here and nowhere else.  Two rules of the Messages API drive it:
    every tool result for one assistant turn must arrive in a *single* user message, and
    two messages of the same role may not sit next to each other.

    The usage block is passed on as the provider sent it: `common/usage.py` already knows
    that this protocol reports `cache_read_input_tokens` *disjoint* from `input_tokens`,
    which is the one convention that changes the arithmetic rather than the spelling.
    """

    def __init__(self, spec, timeout: float) -> None:
        self.spec = spec
        self._url = spec.base_url
        if not self._url.endswith("/v1/messages"):
            self._url = self._url.rstrip("/") + "/v1/messages"
        self._http = httpx.Client(trust_env=False, timeout=timeout)

    @staticmethod
    def _translate(messages: list) -> tuple:
        """OpenAI message list -> (system, anthropic messages)."""
        system_parts, out = [], []

        def push(role: str, block) -> None:
            blocks = block if isinstance(block, list) else [block]
            if out and out[-1]["role"] == role:
                out[-1]["content"].extend(blocks)
            else:
                out.append({"role": role, "content": list(blocks)})

        for message in messages:
            role = message.get("role")
            content = message.get("content") or ""
            if role == "system":
                system_parts.append(content)
            elif role == "tool":
                push("user", {"type": "tool_result",
                              "tool_use_id": message.get("tool_call_id", ""),
                              "content": content or "(no output)"})
            elif role == "assistant":
                blocks = []
                if content.strip():
                    blocks.append({"type": "text", "text": content})
                for call in message.get("tool_calls") or []:
                    function = call.get("function", {})
                    try:
                        arguments = json.loads(function.get("arguments") or "{}")
                    except json.JSONDecodeError:
                        arguments = {}
                    blocks.append({"type": "tool_use", "id": call.get("id", ""),
                                   "name": function.get("name", ""), "input": arguments})
                # An assistant turn with neither text nor a call cannot be replayed; the
                # API rejects an empty content list.
                push("assistant", blocks or [{"type": "text", "text": "(no content)"}])
            else:
                push("user", {"type": "text", "text": content or "(empty)"})
        return "\n\n".join(system_parts), out

    @staticmethod
    def _tools(tools: list) -> list:
        converted = []
        for tool in tools or []:
            function = tool.get("function", tool)
            converted.append({
                "name": function.get("name", ""),
                "description": function.get("description", ""),
                "input_schema": function.get("parameters")
                                or {"type": "object", "properties": {}},
            })
        return converted

    def ask(self, *, messages: list, tools: list, effort: str, max_tokens: int,
            timeout: float, tool_choice: str) -> _Answer:
        del effort  # Anthropic prices reasoning as a token budget, not as an effort word.
        system, converted = self._translate(messages)
        body = {"model": self.spec.model_id, "max_tokens": max_tokens,
                "messages": converted}
        if system:
            body["system"] = system
        if tools:
            body["tools"] = self._tools(tools)
            if tool_choice in ("auto", "any"):
                body["tool_choice"] = {"type": tool_choice}
        if self.spec.thinking_budget and "thinking" not in self.spec.strip:
            body["thinking"] = {"type": "enabled",
                                "budget_tokens": self.spec.thinking_budget}
        for name in self.spec.strip:
            body.pop(name, None)

        headers = {"content-type": "application/json",
                   "anthropic-version": "2023-06-01",
                   "authorization": f"Bearer {self.spec.api_key}"}
        response = self._http.post(self._url, json=body, headers=headers, timeout=timeout)
        if response.status_code >= 400:
            raise ProviderError(f"HTTP {response.status_code}: {response.text[:400]}")
        payload = response.json()

        text, calls, thinking = "", [], 0
        for block in payload.get("content") or []:
            kind = block.get("type")
            if kind == "text":
                text += block.get("text", "")
            elif kind == "thinking":
                thinking += len(block.get("thinking", "") or "")
            elif kind == "tool_use":
                calls.append(ToolCall(block.get("id", ""), block.get("name", ""),
                                      json.dumps(block.get("input") or {})))
        raw = payload.get("usage") or {}
        stop = payload.get("stop_reason") or ""
        return _Answer(
            text=text,
            calls=calls,
            # Spelled the OpenAI way, because that is what the callers already read.
            finish_reason={"tool_use": "tool_calls", "end_turn": "stop",
                           "max_tokens": "length"}.get(stop, stop),
            reasoning_chars=thinking,
            usage=raw,
        )


class Client:
    """A thread-safe caller with retry, an in-flight cap and an optional cache.

    One Client serves every model a run touches.  `complete(..., model="ds-flash")` and
    `complete(..., model="solver-pro")` from the same instance each reach their own endpoint
    with their own key, because the alias -- not the Client -- carries that.
    """

    def __init__(self, config: Config, ledger: Ledger | None = None,
                 role: str = "") -> None:
        self.config = config
        self.ledger = ledger or Ledger()
        self.role = role
        self._transports: dict = {}
        self._transport_lock = threading.Lock()
        self._slots = threading.BoundedSemaphore(config.max_inflight or 1_000_000)
        self._cache_dir = CACHE

    # --- endpoints ------------------------------------------------------------
    def spec_for(self, model: str | None):
        """The registry entry for `model`, or the run's own provider when it has none."""
        name = model or self.config.model
        found = models.resolve(name)
        if found is not None:
            return found
        # No registry entry: the run's configured provider, addressed by raw model id.
        # This is what every command line did before the registry existed, and it is what
        # keeps a raw vendor id working beside a registered alias.
        return models.ModelSpec(
            alias=models.normalize(name), route="deepseek", model_id=name,
            base_url=self.config.base_url, key_env="DEEPSEEK_API_KEY",
            api_key=self.config.api_key)

    def _transport(self, spec):
        if not spec.api_key or spec.api_key.startswith("<"):
            raise SystemExit(
                f"model {spec.alias!r} needs {spec.key_env}, which is unset or still a "
                f"placeholder.\nPut a real key in .env, or run "
                f"`python -m procarena.cli models` to see what is configured.")
        key = spec.endpoint_key
        with self._transport_lock:
            transport = self._transports.get(key)
            if transport is None:
                builder = (_AnthropicTransport if spec.protocol == "anthropic"
                           else _OpenAITransport)
                transport = builder(spec, self.config.timeout)
                self._transports[key] = transport
            return transport

    def preflight(self, names) -> list:
        """Resolve every model a run will use, before the worker pool starts.

        The database gets this treatment already, for the reason stated at its call site:
        a wrong password should cost one clear error, not one per worker thread.  A model
        name deserves it more, because the registry is deliberately permissive -- a name
        it does not know is passed through as a raw vendor id, which is what keeps
        a raw vendor id working alongside a registered alias. The cost of that
        permissiveness is that a *typo* is indistinguishable from a vendor id, and without
        this check it surfaces as a provider error minutes into a run.

        Returns `(name, spec)` per distinct model so the caller can show where each one
        went; raises before anything is spent when one cannot be reached at all.
        """
        seen, out = set(), []
        for name in names:
            if not name or name in seen:
                continue
            seen.add(name)
            spec = self.spec_for(name)
            if not spec.api_key or spec.api_key.startswith("<"):
                known = ", ".join(models.aliases()) or "(registry empty)"
                if models.resolve(name) is None:
                    raise SystemExit(
                        f"model {name!r} is not in the registry, and the direct provider "
                        f"it fell back to has no key: {spec.key_env} is unset or still a "
                        f"placeholder.\n"
                        f"Either it is a typo, or it is a vendor model id that needs "
                        f"{spec.key_env} set.\n"
                        f"Registered aliases: {known}")
                raise SystemExit(
                    f"model {name!r} needs {spec.key_env}, which is unset or still a "
                    f"placeholder. Put a real key in .env.")
            out.append((name, spec))
        return out

    @staticmethod
    def describe(pairs) -> str:
        """`name -> host` per model, for a run's opening lines."""
        parts = []
        for name, spec in pairs:
            host = spec.base_url.split("//")[-1].split("/")[0]
            parts.append(f"{name} [{spec.route} {host}]")
        return " · ".join(parts)

    def _budget(self, spec) -> int:
        """The run's output budget, lowered to the model's ceiling when it has one."""
        if spec.max_tokens:
            return min(self.config.max_tokens, spec.max_tokens)
        return self.config.max_tokens

    # --- accounting -----------------------------------------------------------
    def _usage(self, completion, model: str, effort: str, started: float, *,
               wasted: bool = False) -> Usage:
        """One reply's bill, with the cache split normalised across providers.

        Every `Usage` in the code base is built here, so the day a solver is pointed at a
        provider that spells its cache fields differently, common/usage.py is the only
        file that has to learn about it.  The model recorded is the *alias*, not the
        vendor id: the same weights are often reachable under different ids behind
        different gateways, and the report should say which route a run paid for.
        """
        raw = getattr(completion, "usage", None)
        parts = usage_module.split(raw, ratio=self.config.cache_hit_ratio)
        # Two spellings for the same number: Chat Completions says `completion_tokens`,
        # Anthropic Messages says `output_tokens`, and a dict holder answers neither to
        # getattr -- so it is read the same way every other field on this block is.
        output = (usage_module.field(raw, "completion_tokens")
                  or usage_module.field(raw, "output_tokens") or 0)
        return Usage(
            model, effort, parts.input_tokens, output,
            time.time() - started,
            role=self.role,
            cached_input_tokens=parts.cached_input_tokens,
            cache_write_tokens=parts.cache_write_tokens,
            cache_source=parts.source,
            wasted=wasted,
        )

    # --- cache ----------------------------------------------------------------
    def _cache_path(self, spec, effort: str, prompt: str) -> Path:
        key = hashlib.sha256(
            f"{spec.alias}|{spec.model_id}|{effort}|{prompt}".encode("utf-8")
        ).hexdigest()
        return self._cache_dir / f"{key}.json"

    # --- the call -------------------------------------------------------------
    def _ask(self, spec, *, messages: list, tools: list, effort: str, label: str,
             tool_choice: str, what: str) -> tuple:
        """Retry loop shared by `complete` and `converse`."""
        transport = self._transport(spec)
        started = time.time()
        last: Exception | None = None
        wasted: list = []
        for attempt in range(self.config.max_retries):
            try:
                with self._slots:
                    answer = transport.ask(
                        messages=messages, tools=tools, effort=effort,
                        max_tokens=self._budget(spec), timeout=self.config.timeout,
                        tool_choice=tool_choice)
                # Empty content is normal when the model called a tool, and is the
                # truncated-mid-reasoning failure otherwise -- raised with the two facts
                # that separate "raise the budget" from "the provider hiccuped".
                if not answer.text.strip() and not answer.calls:
                    # Billed in full -- reasoning spends the same budget as content, and
                    # this failure is deterministic for the prompt, so every retry re-pays
                    # it.  Booked before the raise so the tokens are not lost.
                    burned = self._usage(answer, spec.alias, effort, started, wasted=True)
                    self.ledger.add(burned)
                    wasted.append(burned)
                    raise ProviderError(
                        f"empty content{'' if what == 'call' else ' and no tool call'} "
                        f"(finish_reason={answer.finish_reason}, "
                        f"reasoning_chars={answer.reasoning_chars})")
                usage = self._usage(answer, spec.alias, effort, started)
                self.ledger.add(usage)
                return answer, usage, wasted
            except Exception as error:  # noqa: BLE001 - every failure mode is retryable
                last = error
                if attempt + 1 >= self.config.max_retries:
                    break
                # Jitter: a whole pool hits a rate limit at the same instant, and an
                # undithered backoff marches all of it back in at the same instant too.
                delay = min(2 ** attempt, 30) * (0.5 + random.random())
                time.sleep(delay)

        raise ProviderError(
            f"{spec.alias}/{effort} {what} failed after {self.config.max_retries} "
            f"attempts{f' [{label}]' if label else ''}: {_redact(last)}", wasted) from last

    def complete(self, prompt: str, *, model: str | None = None,
                 effort: str = "high", label: str = "") -> Reply:
        spec = self.spec_for(model)

        if self.config.cache:
            path = self._cache_path(spec, effort, prompt)
            if path.is_file():
                payload = json.loads(path.read_text(encoding="utf-8"))
                # `cached=True` and, deliberately, no ledger entry: a disk-cache replay
                # costs this run nothing, and counting the original call's tokens again
                # would make an iteration run look like it had paid for them twice.  The
                # replay is still visible, as `cached_calls` in the per-task block.
                usage = Usage(spec.alias, effort, payload.get("input_tokens", 0),
                              payload.get("output_tokens", 0), 0.0, cached=True,
                              role=self.role,
                              cached_input_tokens=payload.get("cached_input_tokens", 0),
                              cache_source=payload.get("cache_source", "none"))
                return Reply(payload["text"], usage)

        answer, usage, wasted = self._ask(
            spec, messages=[{"role": "user", "content": prompt}], tools=[],
            effort=effort, label=label, tool_choice="auto", what="call")

        if self.config.cache:
            path = self._cache_path(spec, effort, prompt)
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(json.dumps({
                "text": answer.text, "input_tokens": usage.input_tokens,
                "output_tokens": usage.output_tokens, "label": label,
                "cached_input_tokens": usage.cached_input_tokens,
                "cache_source": usage.cache_source,
            }), encoding="utf-8")
        return Reply(answer.text, usage, wasted)

    # --- the conversation -----------------------------------------------------
    def converse(self, messages: list, tools: list, *, model: str | None = None,
                 effort: str = "high", label: str = "",
                 tool_choice: str = "auto") -> Turn:
        """One assistant turn over a message list, with tools.

        `complete` is single-shot by design and every builder stage is happy with it.  The
        episode is not: the solver is the system under test and should be exercised through
        the interface a real agent uses, which means the provider's own function calling
        rather than a hand-rolled "reply with a JSON block" convention.

        Not cached.  `complete`'s cache is keyed on the prompt, and no two turns of a
        conversation have the same message list, so a cache here would only ever miss.
        """
        spec = self.spec_for(model)
        answer, usage, wasted = self._ask(
            spec, messages=messages, tools=tools or [], effort=effort, label=label,
            tool_choice=tool_choice if tools else "auto", what="conversation")

        raw = {"role": "assistant", "content": answer.text}
        if answer.calls:
            raw["tool_calls"] = [
                {"id": call.id, "type": "function",
                 "function": {"name": call.name, "arguments": call.arguments},
                 **call.extra}
                for call in answer.calls
            ]
        return Turn(answer.text, answer.calls, usage, answer.finish_reason, raw, wasted)


def _redact(error: Exception | None) -> str:
    """Scrub every key the process can reach, not just the one the run started with."""
    text = str(error)
    keys = [os.environ.get("DEEPSEEK_API_KEY", ""), *models.secrets()]
    for key in keys:
        if key:
            text = text.replace(key, "<redacted>")
    return text
