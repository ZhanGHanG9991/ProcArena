"""A reply that quotes a document back must not be mistaken for a fenced reply.

Multi-turn operators echo passages of the surface into their JSON -- a B3 bug report
carries a ```sql block, an A3 example is nothing but one.  A fence-stripper that searched
anywhere in the text found that inner fence, returned its contents, and threw the reply
away.  The rule is that a fence either wraps the whole reply or is payload.
"""

from __future__ import annotations

import json

import pytest

from procarena.common import replies


def test_bare_json_containing_a_fenced_block_survives():
    payload = {"masks": [{"unit": "U1", "answer": "```sql\nCALL sp(1);\n```"}]}
    parsed = replies.parse(json.dumps(payload), ("masks",))
    assert parsed.data == payload
    assert not parsed.repaired


def test_a_reply_wrapped_in_a_fence_is_still_unwrapped():
    payload = {"document": "hello"}
    parsed = replies.parse("```json\n" + json.dumps(payload) + "\n```", ("document",))
    assert parsed.data == payload


def test_a_wrapped_reply_whose_payload_has_inner_fences_survives():
    payload = {"answer": "```sql\nCALL sp(1);\n```"}
    parsed = replies.parse("```json\n" + json.dumps(payload) + "\n```", ("answer",))
    assert parsed.data == payload


def test_prose_around_bare_json_is_still_tolerated():
    parsed = replies.parse('Sure, here you go: {"a": "b"} -- hope that helps', ("a",))
    assert parsed.data == {"a": "b"}


def test_a_reply_with_no_object_still_raises():
    with pytest.raises(ValueError):
        replies.parse("no json here at all", ("a",))
