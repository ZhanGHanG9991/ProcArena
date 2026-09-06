"""Compatibility for gateways that expose native tool tags as text."""

from procarena.common.llm import _raw_text_tool_calls


def test_plain_content_is_untouched():
    text, calls = _raw_text_tool_calls("ordinary answer")
    assert text == "ordinary answer"
    assert calls == []


def test_r1_fenced_tool_call_is_recovered():
    text, calls = _raw_text_tool_calls(
        "thinking prefix<｜tool▁sep｜>get_schema\n```json\n{}\n```"
        "<｜tool▁call▁end｜><｜tool▁calls▁end｜>")
    assert text == "thinking prefix"
    assert [(call.id, call.name, call.arguments) for call in calls] == [
        ("call_text_0", "get_schema", "{}")]


def test_multiple_r1_tool_calls_are_recovered():
    text, calls = _raw_text_tool_calls(
        "<｜tool▁sep｜>sample_rows\n```json\n{\"table\":\"t\"}\n```"
        "<｜tool▁call▁end｜>"
        "<｜tool▁sep｜>get_schema\n{}<｜tool▁call▁end｜>"
        "<｜tool▁calls▁end｜>")
    assert text == ""
    assert [(call.name, call.arguments) for call in calls] == [
        ("sample_rows", '{"table":"t"}'), ("get_schema", "{}")]


def test_incomplete_r1_tag_is_not_guessed_at():
    original = "prefix<｜tool▁sep｜>get_schema\n```json\n{}\n```"
    text, calls = _raw_text_tool_calls(original)
    assert text == original
    assert calls == []


def test_r1_missing_opening_tag_is_inferred_from_unique_schema():
    tools = [
        {"type": "function", "function": {"name": "ask_user", "parameters": {
            "type": "object", "properties": {"question": {"type": "string"}},
            "required": ["question"]}}},
        {"type": "function", "function": {"name": "submit", "parameters": {
            "type": "object", "properties": {"answer": {"type": "string"}},
            "required": ["answer"]}}},
    ]
    text, calls = _raw_text_tool_calls(
        'garbled prefix\n```json\n{"question":"Which rule?"}\n```'
        '<｜tool▁call▁end｜><｜tool▁calls▁end｜>', tools)
    assert text == "garbled prefix"
    assert [(call.name, call.arguments) for call in calls] == [
        ("ask_user", '{"question":"Which rule?"}')]


def test_r1_missing_name_is_not_inferred_when_schema_is_ambiguous():
    tools = [
        {"type": "function", "function": {"name": "get_schema", "parameters": {
            "type": "object", "properties": {}, "required": []}}},
        {"type": "function", "function": {"name": "reset_scratch", "parameters": {
            "type": "object", "properties": {}, "required": []}}},
    ]
    original = ('```json\n{}\n```<｜tool▁call▁end｜>'
                '<｜tool▁calls▁end｜>')
    text, calls = _raw_text_tool_calls(original, tools)
    assert text == original
    assert calls == []


def test_r1_trailing_fence_and_garbage_are_dropped_after_json():
    text, calls = _raw_text_tool_calls(
        '<｜tool▁sep｜>ask_user\n{"question":"Which rule?"}\n```到此 الآخر'
        '<｜tool▁call▁end｜><｜tool▁calls▁end｜>')
    assert text == ""
    assert [(call.name, call.arguments) for call in calls] == [
        ("ask_user", '{"question":"Which rule?"}')]
