"""The dialect rules that were learned from a server, not from a manual.

Each of these exists because a generated procedure was actually rejected, and each is one
sentence in a prompt rather than a gate -- which is cheaper, but also invisible if someone
trims the prompt later.  Pinning them here makes the trim show up as a failing test.
"""

from __future__ import annotations

from procarena.common.dialect import DIALECT_NAMES, DIALECT_NOTES


def test_every_dialect_has_a_name_and_notes():
    assert set(DIALECT_NAMES) == set(DIALECT_NOTES) == {"postgres", "oracle"}


def test_postgres_is_told_to_quote_mixed_case_identifiers():
    """Measured: an unquoted "Country_ID" compiles and then fails on every call."""
    note = DIALECT_NOTES["postgres"]
    assert "double quotes" in note and "lower case" in note


def test_oracle_is_told_parameters_take_unconstrained_types():
    """Measured: C2 tier 1 rejected a translation with `para_Sex VARCHAR2(32767)`.

    PLS-00103 at compile time, and tier 2 alone could not see it -- the round trip was
    behaviourally faithful, so a source that is not valid Oracle passed as C2's material.
    """
    note = DIALECT_NOTES["oracle"]
    assert "VARCHAR2(32767)" in note        # the shape that was rejected
    assert "unconstrained" in note.lower()
    assert "DECLARE" in note                # and that locals are the opposite case
