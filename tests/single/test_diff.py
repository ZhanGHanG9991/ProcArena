"""B3's submission format.

A diff that does not apply is a *failed submission*, so the applier's strictness is the
grading criterion, not an implementation detail -- which makes the rejection paths as
load-bearing as the happy one.
"""

from __future__ import annotations

from procarena.single import diff

BUGGY = "line one\nline two\nline three\nline four"
FIXED = "line one\nLINE TWO\nline three\ninserted\nline four"


def test_a_generated_diff_round_trips():
    payload = diff.make(BUGGY, FIXED)
    applied = diff.apply(BUGGY, payload)
    assert applied.ok
    assert applied.text == FIXED


def test_edits_are_keyed_to_the_original_numbering():
    """Order in the array must not matter: every `line` refers to the file as supplied."""
    payload = {"edits": [{"line": 3, "old": "line three", "new": "THREE"},
                         {"line": 1, "old": "line one", "new": "ONE"}]}
    assert diff.apply(BUGGY, payload).text == "ONE\nline two\nTHREE\nline four"
    payload["edits"].reverse()
    assert diff.apply(BUGGY, payload).text == "ONE\nline two\nTHREE\nline four"


def test_insert_and_delete():
    inserted = diff.apply(BUGGY, {"edits": [{"line": 2, "old": "", "new": "new line"}]})
    assert inserted.text.splitlines()[1] == "new line"
    deleted = diff.apply(BUGGY, {"edits": [{"line": 2, "old": "line two", "new": ""}]})
    assert "line two" not in deleted.text


def test_a_multi_line_anchor_must_match_in_full():
    payload = {"edits": [{"line": 2, "old": "line two\nline three", "new": "merged"}]}
    assert diff.apply(BUGGY, payload).text == "line one\nmerged\nline four"


def test_a_mismatched_anchor_is_rejected():
    result = diff.apply(BUGGY, {"edits": [{"line": 2, "old": "not this", "new": "x"}]})
    assert not result.ok
    assert "does not match" in result.error


def test_overlapping_edits_are_rejected():
    result = diff.apply(BUGGY, {"edits": [
        {"line": 1, "old": "line one\nline two", "new": "a"},
        {"line": 2, "old": "line two", "new": "b"}]})
    assert not result.ok
    assert "overlap" in result.error


def test_two_insertions_at_the_same_line_are_rejected():
    result = diff.apply(BUGGY, {"edits": [{"line": 2, "old": "", "new": "a"},
                                          {"line": 2, "old": "", "new": "b"}]})
    assert not result.ok


def test_malformed_submissions_are_rejected_not_repaired():
    assert not diff.apply(BUGGY, {}).ok
    assert not diff.apply(BUGGY, {"edits": []}).ok
    assert not diff.apply(BUGGY, {"edits": [{"line": "two", "old": "", "new": "x"}]}).ok
    assert not diff.apply(BUGGY, {"edits": [{"line": 99, "old": "x", "new": "y"}]}).ok
    assert not diff.apply(BUGGY, "not an object").ok
    assert not diff.apply(BUGGY, {"edits": [{"line": 1, "old": 5, "new": "y"}]}).ok
