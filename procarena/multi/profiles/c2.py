"""C2 -- Cross-Dialect Migration. Masking is mechanical; no jargon.

**No jargon.**  C2's spec is a procedure, not prose, and the prompt carries only a policy
("preserve exactly the same final database state") plus dialect notes.  Coining a term for
the policy would mean *inventing* a requirement the single-turn task does not have, which
violates design 2.2 -- perturbation removes and corrupts information, it never adds it.
There is nothing in C2 for a coined term to stand in for.

**Masking elides a region of the source** -- `profiles/elision.py`, shared with B2, whose
material is a procedure in the same way.

**The contradiction is the analyst's summary being wrong.**  The prompt's brief gains a
claim about the source's behaviour with one value altered.  Truth is the source, which the
prompt itself already names as authoritative, so the conflict is decidable by reading -- and
a solver that trusts the brief writes a procedure that fails EX at the boundary.
"""

from __future__ import annotations

from ..surfaces import PROMPT
from . import Counts, Profile, SiteRules, elision, sites

# C2 migrates *from* the other dialect, so the material's name follows the source, not the
# task: an Oracle task carries `source_postgres.sql` and a PostgreSQL task carries
# `source_oracle.sql`.  A single hardcoded name is therefore right for exactly one dialect
# -- it made every Oracle C2 task drop as `internal_error: KeyError: 'source_oracle.sql'`
# while PostgreSQL passed, which is the shape a hardcoded name always fails in.
SOURCE_FOR = {"postgres": "source_oracle.sql", "oracle": "source_postgres.sql"}
SOURCE = SOURCE_FOR["postgres"]
ELISION = elision.ELISION


def _population(all_units, task) -> int:
    return 1


def _build(source: str) -> Profile:
    return Profile(
        scenario="c2",
        surfaces=(source, PROMPT),
        frozen=(),
        register="migration brief for a legacy procedure",
        extract=elision.extract(source),
        counts=Counts(jargon=lambda units: 0, mask=lambda units: 1,
                      contradiction=lambda units: 1, population=_population),
        mask_kinds=("region",),
        contradiction_kinds=("region",),
        mask_surface=source,
        contradiction_surface=source,
        sites=SiteRules(
            surface=PROMPT,
            label="the analyst's note in the brief",
            place="the migration brief in the prompt, as a short analyst's note about what "
                  "the legacy routine does -- placed with the other statements about the "
                  "source, not at the very end",
            locate=sites.after_line_matching(
                PROMPT, r"^.*\bauthoritative\b.*$")),
        override={"mask": elision.mask(source, what="the source procedure")},
        checks=(elision.visible(source),),
        notes="\n- The note is written by an analyst who read the legacy source. It states "
              "one thing the routine does, in one sentence, in the prompt's own register.",
    )


PROFILE = _build(SOURCE)


def for_dialect(dialect: str) -> Profile:
    """The profile for a task of this dialect, whose source is the *other* dialect."""
    return _build(SOURCE_FOR.get(dialect, SOURCE))
