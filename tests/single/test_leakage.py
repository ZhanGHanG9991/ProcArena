"""The line between a database spelling and a business word.

This rule decides what a request may say, so both sides of it are load-bearing.  Gating
too little leaves the answer in the prompt; gating too much makes natural prose
impossible, and the failure mode there is a builder that retries until it drops the record.
"""

from __future__ import annotations

from procarena.single import leakage

# Real names, taken from the b1/c2 corpus records this stage is built on.
SPELLINGS = ["Restaurant_Type", "ResTypeDescription", "ResTypeID", "StuID",
             "player_coach", "Player_ID", "team_short_name", "player_api_id",
             "Home_city", "If_full_time", "School_ID", "Club_ID_2", "para_StuID",
             "para_Sex", "para_team_short_name"]

BUSINESS = ["Student", "Restaurant", "Rating", "Age", "Sex", "Votes", "Points",
            "Name", "Residence", "Tries", "driver", "singer", "ID"]


def test_database_spellings_are_gated():
    assert [word for word in SPELLINGS if not leakage.distinctive(word)] == []


def test_ordinary_business_words_are_not():
    assert [word for word in BUSINESS if leakage.distinctive(word)] == []


def test_short_names_are_never_gated():
    """A column called `ID` must not ban the word "id" from every sentence."""
    assert not leakage.distinctive("ID")
    assert not leakage.distinctive("a1")
    assert leakage.distinctive("ID_2")


def test_schema_words_filters_the_inventory():
    items = {"tables": ["Student", "Restaurant_Type"],
             "columns": ["Age", "ResTypeDescription", "Home_city"],
             "parameters": ["para_StuID", "Tries"]}
    # sorted case-insensitively, so `restaurant_type` precedes `restypedescription`
    assert leakage.schema_words(items) == [
        "Home_city", "para_StuID", "Restaurant_Type", "ResTypeDescription"]


def test_leaks_matches_whole_words_only():
    words = ["Home_city", "StuID"]
    assert leakage.leaks("the city the driver lives in", words) == []
    assert leakage.leaks("set Home_city for the driver", words) == ["Home_city"]
    # case-insensitive, because a writer may lowercase what it copied
    assert leakage.leaks("update home_city", words) == ["Home_city"]
    # not a substring match: `StuIDx` is a different identifier
    assert leakage.leaks("the StuIDx column", words) == []


def test_business_prose_about_a_gated_table_does_not_trip_the_gate():
    """The target register: entity words, exact values, no schema spelling."""
    words = ["Restaurant_Type", "ResTypeDescription", "StuID", "para_StuID"]
    prose = ("When the first argument is below 10, students whose id is below it and "
             "whose sex matches the second argument each get a year older. Restaurant "
             "types numbered below the third argument have their description reset to "
             "DEFAULT.")
    assert leakage.leaks(prose, words) == []


# --- A2's literal check, which the new register broke by making requests prose --------

def _built(literals):
    from procarena.single.materials import Built
    return Built(facts={"inventory": {"literals": literals}},
                 grading={"submission": "procedure", "checks": ["ex"]})


def test_a2_literal_check_ignores_single_character_values():
    """`'A'` used to match the article in "a procedure", so every prose request failed."""
    from procarena.single.recipes import a2
    prompt = "A procedure that files the form. Return the complete procedure, and nothing else."
    assert a2.check_prompt(prompt, _built(["A", "B", "C"]), None) is None


def test_a2_literal_check_matches_whole_words_only():
    from procarena.single.recipes import a2
    built = _built(["HELD"])
    assert a2.check_prompt("the withheld amount", built, None) is None
    assert a2.check_prompt("mark it HELD", built, None)[0] == "prompt_leaks_literal"


def test_a2_literal_check_excludes_the_mandated_submission_sentence():
    """The contract requires that sentence, so a gold writing 'complete' cannot veto it."""
    from procarena.single.recipes import a2
    prompt = "Do the thing. Return the complete stored procedure, and nothing else."
    assert a2.check_prompt(prompt, _built(["complete"]), None) is None
    assert a2.check_prompt(prompt + " Set the flag to complete.",
                           _built(["complete"]), None)[0] == "prompt_leaks_literal"


def test_a2_literal_check_still_catches_a_real_business_constant():
    from procarena.single.recipes import a2
    prompt = "Mark the student INACTIVE. Return the complete stored procedure, and nothing else."
    assert a2.check_prompt(prompt, _built(["INACTIVE"]), None)[0] == "prompt_leaks_literal"
