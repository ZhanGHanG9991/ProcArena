"""The registry, and the OpenAI -> Anthropic translation that lets one alias name either.

Nothing here touches the network: a registry line is text, and the translation is a pure
function of a message list, which is exactly the part that would be expensive to debug
against a live endpoint.
"""

import os

import pytest

from procarena.common import models
from procarena.common.config import Config, _value, load_env
from procarena.common.llm import Client, _AnthropicTransport


@pytest.fixture(autouse=True)
def clean_registry(monkeypatch):
    """Each test declares its own registry and sees nothing from the developer's .env."""
    for name in list(os.environ):
        if name.startswith(models.PREFIX) or name.startswith(models.ROUTE_OVERRIDE):
            monkeypatch.delenv(name, raising=False)
    # The code ships no endpoint, so a test that uses a gateway route must say where it
    # is -- exactly as a real .env does.
    monkeypatch.setenv(models.root_env("path_gateway"), "https://gateway.example/crawl")
    monkeypatch.setenv(models.root_env("ark"), "https://ark.example/api/v3")
    models.registry(refresh=True)
    yield
    models._CACHE.clear()


def declare(monkeypatch, suffix, line, **keys):
    for name, value in keys.items():
        monkeypatch.setenv(name, value)
    monkeypatch.setenv(f"{models.PREFIX}{suffix}", line)
    return models.registry(refresh=True)


# --- registry -----------------------------------------------------------------

def test_alias_is_reachable_by_every_spelling(monkeypatch):
    declare(monkeypatch, "DS_PRO", "path_gateway | vendor-pro | AK", AK="k")
    for spelling in ("ds-pro", "ds_pro", "DS_PRO", " Ds-Pro "):
        assert models.resolve(spelling).model_id == "vendor-pro"


def test_path_gateway_bakes_the_deployment_into_the_base_url(monkeypatch):
    """The gateway routes on the path, so two aliases must not share one base_url."""
    declare(monkeypatch, "DS_PRO", "path_gateway | vendor-pro | AK", AK="k")
    declare(monkeypatch, "DS_FLASH", "path_gateway | vendor-flash | AK", AK="k")
    pro, flash = models.resolve("ds-pro"), models.resolve("ds-flash")
    assert pro.base_url.endswith("/deployments/vendor-pro")
    assert flash.base_url.endswith("/deployments/vendor-flash")
    assert pro.endpoint_key != flash.endpoint_key


def test_ark_aliases_share_one_endpoint(monkeypatch):
    """Ark routes on the body, so both aliases are one HTTP client."""
    declare(monkeypatch, "SEED_PRO", "ark | ep-pro | AK", AK="k")
    declare(monkeypatch, "SEED_LITE", "ark | ep-lite | AK", AK="k")
    assert (models.resolve("seed-pro").endpoint_key
            == models.resolve("seed-lite").endpoint_key)


def test_options_are_parsed(monkeypatch):
    declare(monkeypatch, "MESSAGES",
            "anthropic | vendor-messages-v2 | RELAY | alias=messages.v2, "
            "base_url=http://relay:9105/v1/messages, max_tokens=8192, strip=thinking, "
            "price_in=1.5, price_out=7.5, note=capped",
            RELAY="k")
    spec = models.resolve("messages.v2")
    assert spec.base_url == "http://relay:9105/v1/messages"
    assert spec.max_tokens == 8192
    assert spec.strip == ("thinking",)
    assert spec.price == (1.5, 7.5)
    assert spec.notes == "capped"
    assert spec.protocol == "anthropic"
    # The variable's own name keeps working alongside the alias it declared.
    assert models.resolve("messages").alias == "messages.v2"


def test_the_route_root_comes_from_the_environment(monkeypatch):
    """No endpoint is compiled in: the root is deployment, the suffix is design."""
    monkeypatch.setenv(models.root_env("path_gateway"), "https://mirror/base/")
    declare(monkeypatch, "DS_PRO", "path_gateway | vendor-pro | AK", AK="k")
    assert (models.resolve("ds-pro").base_url
            == "https://mirror/base/openai/deployments/vendor-pro")


def test_a_route_with_no_root_configured_names_the_variable_to_set(monkeypatch):
    monkeypatch.delenv(models.root_env("ark"), raising=False)
    with pytest.raises(SystemExit, match="PROCARENA_ROUTE_ARK"):
        declare(monkeypatch, "X", "ark | ep-x | AK", AK="k")


def test_no_endpoint_is_hardcoded_except_the_public_vendor_one():
    """A private gateway address must never live in a file that gets committed."""
    import inspect
    source = inspect.getsource(models)
    hosts = [line for line in source.splitlines()
             if "https://" in line and "example" not in line]
    assert all("api.deepseek.com" in line for line in hosts), hosts


def test_a_route_without_a_default_endpoint_must_supply_one(monkeypatch):
    with pytest.raises(SystemExit, match="PROCARENA_ROUTE_ANTHROPIC|base_url"):
        declare(monkeypatch, "X", "anthropic | m | AK", AK="k")


@pytest.mark.parametrize("line,message", [
    ("path_gateway | only-two-fields", "route | model_id | key_env"),
    ("nosuchroute | m | AK", "unknown route"),
    ("path_gateway | m | AK | bare_option", "is not `name=value`"),
    ("path_gateway | m | AK | wat=1", "unknown option"),
])
def test_a_malformed_line_names_its_own_problem(monkeypatch, line, message):
    with pytest.raises(SystemExit, match=message):
        declare(monkeypatch, "X", line, AK="k")


def test_an_unregistered_name_is_not_an_error(monkeypatch):
    """It is still a valid vendor id against the run's own provider."""
    declare(monkeypatch, "DS_PRO", "path_gateway | vendor-pro | AK", AK="k")
    assert models.resolve("deepseek-v4-pro") is None
    with pytest.raises(SystemExit, match="Registered aliases"):
        models.require("deepseek-v4-pro")


def test_a_unique_vendor_id_resolves_without_its_alias(monkeypatch):
    declare(monkeypatch, "DS_PRO", "path_gateway | vendor-pro | AK", AK="k")
    assert models.resolve("vendor-pro").alias == "ds-pro"


def test_secrets_are_collected_for_redaction(monkeypatch):
    declare(monkeypatch, "A", "ark | ep-a | AK_ONE", AK_ONE="secret-one")
    declare(monkeypatch, "B", "ark | ep-b | AK_TWO", AK_TWO="secret-two")
    assert set(models.secrets()) == {"secret-one", "secret-two"}


# --- how the Client uses a spec ------------------------------------------------

def test_budget_is_capped_by_the_model_not_raised_by_it(monkeypatch):
    declare(monkeypatch, "MESSAGES",
            "anthropic | m | AK | base_url=http://r/v1/messages, max_tokens=8192", AK="k")
    declare(monkeypatch, "BIG", "ark | ep-big | AK", AK="k")
    client = Client(Config(api_key="k", max_tokens=65536))
    assert client._budget(models.resolve("messages")) == 8192
    assert client._budget(models.resolve("big")) == 65536


def test_an_unregistered_model_falls_back_to_the_run_provider(monkeypatch):
    client = Client(Config(api_key="key", base_url="https://api.deepseek.com",
                           model="deepseek-v4-pro"))
    spec = client.spec_for(None)
    assert (spec.model_id, spec.base_url) == ("deepseek-v4-pro", "https://api.deepseek.com")
    assert spec.api_key == "key"


def test_a_model_whose_key_is_unset_says_which_variable_is_missing(monkeypatch):
    declare(monkeypatch, "DS_PRO", "path_gateway | vendor-pro | MISSING_AK")
    client = Client(Config(api_key="k"))
    with pytest.raises(SystemExit, match="MISSING_AK"):
        client._transport(models.resolve("ds-pro"))


def test_cache_keys_differ_across_models(monkeypatch):
    declare(monkeypatch, "A", "ark | ep-a | AK", AK="k")
    declare(monkeypatch, "B", "ark | ep-b | AK", AK="k")
    client = Client(Config(api_key="k"))
    a = client._cache_path(models.resolve("a"), "high", "same prompt")
    b = client._cache_path(models.resolve("b"), "high", "same prompt")
    assert a != b


# --- the .env loader ------------------------------------------------------------

@pytest.mark.parametrize("raw,expected", [
    ('"ark | ep | AK"    # a comment', "ark | ep | AK"),
    ("'ark | ep | AK'  # comment", "ark | ep | AK"),
    ("plain-value", "plain-value"),
    # An unquoted value is taken whole: a password may contain '#'.
    ("pa#ssword", "pa#ssword"),
    ('"unterminated', "unterminated"),
])
def test_env_values_keep_hashes_unless_the_value_is_quoted(raw, expected):
    assert _value(raw) == expected


def test_load_env_does_not_override_a_real_environment_variable(tmp_path, monkeypatch):
    path = tmp_path / ".env"
    path.write_text('PROCARENA_MODEL_X="ark | ep-from-file | AK"\n', encoding="utf-8")
    monkeypatch.setenv("PROCARENA_MODEL_X", "ark | ep-from-shell | AK")
    load_env(path)
    assert os.environ["PROCARENA_MODEL_X"] == "ark | ep-from-shell | AK"


# --- OpenAI -> Anthropic --------------------------------------------------------

def test_tool_results_for_one_turn_become_a_single_user_message():
    """The Messages API rejects them spread across two, which is how the runner emits them."""
    system, out = _AnthropicTransport._translate([
        {"role": "user", "content": "do it"},
        {"role": "assistant", "content": "", "tool_calls": [
            {"id": "c1", "function": {"name": "run", "arguments": '{"sql": "a"}'}},
            {"id": "c2", "function": {"name": "run", "arguments": '{"sql": "b"}'}}]},
        {"role": "tool", "tool_call_id": "c1", "content": "rows a"},
        {"role": "tool", "tool_call_id": "c2", "content": "rows b"},
    ])
    assert system == ""
    assert [message["role"] for message in out] == ["user", "assistant", "user"]
    assert [block["type"] for block in out[1]["content"]] == ["tool_use", "tool_use"]
    assert out[1]["content"][0]["input"] == {"sql": "a"}
    results = out[2]["content"]
    assert [block["tool_use_id"] for block in results] == ["c1", "c2"]


def test_a_nudge_after_tool_results_does_not_produce_two_user_turns():
    _, out = _AnthropicTransport._translate([
        {"role": "assistant", "content": "", "tool_calls": [
            {"id": "c1", "function": {"name": "run", "arguments": "{}"}}]},
        {"role": "tool", "tool_call_id": "c1", "content": "rows"},
        {"role": "user", "content": "keep going"},
    ])
    assert [message["role"] for message in out] == ["assistant", "user"]
    assert [block["type"] for block in out[1]["content"]] == ["tool_result", "text"]


def test_a_system_message_is_lifted_out_of_the_message_list():
    system, out = _AnthropicTransport._translate([
        {"role": "system", "content": "be brief"},
        {"role": "user", "content": "hi"},
    ])
    assert system == "be brief"
    assert [message["role"] for message in out] == ["user"]


def test_unparseable_tool_arguments_do_not_crash_the_turn():
    """A model that emits broken JSON should lose the arguments, not the conversation."""
    _, out = _AnthropicTransport._translate([
        {"role": "assistant", "content": "", "tool_calls": [
            {"id": "c1", "function": {"name": "run", "arguments": "{not json"}}]},
    ])
    assert out[0]["content"][0]["input"] == {}


def test_an_empty_assistant_turn_gets_replayable_content():
    _, out = _AnthropicTransport._translate([{"role": "assistant", "content": ""}])
    assert out[0]["content"] == [{"type": "text", "text": "(no content)"}]


def test_tool_schemas_are_renamed_not_restructured():
    converted = _AnthropicTransport._tools([
        {"type": "function", "function": {
            "name": "run_sql", "description": "run it",
            "parameters": {"type": "object", "properties": {"sql": {"type": "string"}}}}}])
    assert converted == [{"name": "run_sql", "description": "run it",
                          "input_schema": {"type": "object",
                                           "properties": {"sql": {"type": "string"}}}}]
