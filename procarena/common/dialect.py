"""What a model has to be told about the dialect it is writing for.

Shared, because both construction stages send it and a prompt that named the dialect one
way in S1 and another way in T3 would be describing two different targets.
"""

from __future__ import annotations

DIALECT_NAMES = {"postgres": "PostgreSQL (PL/pgSQL)", "oracle": "Oracle (PL/SQL)"}

# Measured, not guessed. In the first 27-record run one enhanced gold compiled cleanly and
# then failed on every single call with `column "country_id" does not exist`: the model had
# rewritten the original's `"Country_ID"` as bare `Country_ID`, which the server folds to
# lower case. Neither gate can see it -- G0 reads the signature and G1 counts keywords --
# and PL/pgSQL does not resolve names at CREATE time, so it survives all the way to S4 and
# costs the record. Saying it once here is cheaper than any gate that could catch it.
DIALECT_NOTES = {
    "postgres": """- The schema uses mixed-case identifiers. PostgreSQL folds an \
unquoted identifier to lower case, so every table or column name that is not already \
all-lowercase must be written in double quotes, spelled exactly as the schema spells it: \
`"Country_ID"`, not `Country_ID`. Keep the quoting the original procedure uses. This does \
not fail at compile time -- PL/pgSQL resolves names only when the procedure runs -- so an \
unquoted name produces a procedure that creates cleanly and then fails on every call.""",
    "oracle": """- The schema uses mixed-case identifiers. Oracle folds an unquoted \
identifier to upper case, so every table or column name that is not already all-uppercase \
must be written in double quotes, spelled exactly as the schema spells it. Keep the \
quoting the original procedure uses.
- **Formal parameters take unconstrained types.** Write `para_x VARCHAR2`, never \
`para_x VARCHAR2(32767)`; a length or precision on a subprogram parameter is PLS-00103 at \
compile time. Local variables in the DECLARE section are the opposite -- there \
`VARCHAR2(4000)` is fine and a bare `VARCHAR2` is not.
- **`WHERE CURRENT OF` needs a statically declared cursor.** A `SYS_REFCURSOR` opened with \
`OPEN c FOR SELECT ...` cannot be used in a `CURRENT OF` clause -- that is PLS-00413. \
PL/pgSQL allows exactly that, so a refcursor whose rows are updated positionally must be \
translated into `CURSOR c IS SELECT ... FOR UPDATE;` declared in the DECLARE section, \
opened with `OPEN c;`, fetched into scalars, and tested with `c%NOTFOUND`.""",
}
