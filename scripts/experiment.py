#!/usr/bin/env python3
"""The name of an experiment, composed and parsed in one place.

An experiment here is **one solver, one condition, one dialect, played over every
sub-scenario**.  That is the unit that gets compared against another experiment, so it is
the unit that owns a directory:

    results/experiments/<experiment>/<scenario>/

with the scenario innermost, because a report almost always aggregates the eight and
almost never wants one of them alone.

## The name

    <dialect>_<mode>_<solver>_<budget>_<timestamp>

    pg_interact-loc_solver-pro_b6-2-3_20260827-2140
    pg_direct_ds-flash_nob_20260827-2140

**`_` separates fields; `-` lives inside one.**  That rule is what keeps the name
parseable when a solver is called `ds-flash` or `solver-pro` -- those are one field with a
hyphen in them, not two fields.

| field | values | why it is here |
| --- | --- | --- |
| dialect | `pg`, `ora` | two corpora that must never be pooled |
| mode | `direct`, `direct-tools`, `interact`, `interact-loc`, `interact-gold`, `interact-snippet` | what the solver was given; maps 1:1 onto `episode/runner._condition` minus the budget |
| solver | `solver-pro`, `ds-flash`, ... | the system under test, and the axis that varies most |
| budget | `nob`, `b6-2-3` | off, or base-per_entry-patience |
| timestamp | `YYYYmmdd-HHMM` | last, so runs of the same configuration sort chronologically |

Stable fields come first so that `ls` groups related runs and the timestamp only ever
breaks ties inside a group.

**The user simulator is not in the name.**  It is DeepSeek v4 for every run by standing
decision, and a field that never varies is noise -- `manifest.json` records it per run, so
the day it does vary the record still says so.

Nothing here is the source of truth: `manifest.json` in each scenario directory holds the
full settings, and this name only has to be enough to find a run and to group runs in a
report.  Where the two ever disagree, the manifest is right.
"""

from __future__ import annotations

import argparse
import re
import time
from dataclasses import dataclass

DIALECTS = {"postgres": "pg", "oracle": "ora"}
MODES = ("direct", "direct-tools", "interact", "interact-off",
         "interact-loc", "interact-gold", "interact-snippet")
_NAME = re.compile(
    r"^(?P<dialect>pg|ora)_(?P<mode>direct(?:-tools)?|interact(?:-\w+)?)_"
    r"(?P<solver>.+?)_(?P<budget>nob|b[\d.]+-[\d.]+-[\d.]+)_"
    r"(?P<stamp>\d{8}-\d{4})$")


@dataclass(frozen=True)
class Experiment:
    dialect: str
    mode: str
    solver: str
    budget: str
    stamp: str

    def __str__(self) -> str:
        return f"{self.dialect}_{self.mode}_{self.solver}_{self.budget}_{self.stamp}"


def budget_slug(on: bool, base: float = 6, per_entry: float = 2,
                patience: float = 3) -> str:
    """`nob`, or `b<base>-<per_entry>-<patience>` -- the policy, not a resolved limit.

    The limit is per task (it grows with the oracle), so a run-level name can only carry
    the coefficients.  `episode/runner._condition` makes the same choice for the same
    reason, and the two must not drift: this is that string, minus the `B` and the `L`.
    """
    if not on:
        return "nob"
    parts = [f"{v:g}" for v in (base, per_entry, patience)]
    return "b" + "-".join(parts)


def mode_slug(*, environment: bool, ask_user: bool, fallback: str = "off") -> str:
    """The same four facts `_condition` reads, spelled for a filename.

    `direct` is submit-only -- no environment, no questions -- which is how the
    single-turn baseline is played.  `direct-tools` keeps the environment and drops only
    `ask_user`, and that is the condition a multi-turn run should actually be compared
    against (`cli.command_episode_single` says why).
    """
    if not environment:
        return "direct"
    if not ask_user:
        return "direct-tools"
    return "interact" if fallback in ("", "off") else f"interact-{fallback}"


def name(*, dialect: str, solver: str, environment: bool = True, ask_user: bool = True,
         fallback: str = "off", budget: bool = False, base: float = 6,
         per_entry: float = 2, patience: float = 3, stamp: str = "") -> Experiment:
    short = DIALECTS.get(dialect, dialect)
    if short not in ("pg", "ora"):
        raise SystemExit(f"unknown dialect {dialect!r}")
    return Experiment(short, mode_slug(environment=environment, ask_user=ask_user,
                                       fallback=fallback), solver,
                      budget_slug(budget, base, per_entry, patience),
                      stamp or time.strftime("%Y%m%d-%H%M"))


def parse(text: str) -> Experiment:
    """The inverse, so a report can group runs without opening every manifest."""
    match = _NAME.match(text.strip().rstrip("/"))
    if not match:
        raise SystemExit(
            f"{text!r} is not an experiment name; expected "
            f"<dialect>_<mode>_<solver>_<budget>_<timestamp>, e.g. "
            f"pg_interact-loc_solver-pro_b6-2-3_20260827-2140")
    return Experiment(**match.groupdict())


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    sub = parser.add_subparsers(dest="command", required=True)

    make = sub.add_parser("name", help="compose an experiment name")
    make.add_argument("--dialect", default="postgres")
    make.add_argument("--solver", required=True)
    make.add_argument("--tools", choices=("on", "off"), default="on")
    make.add_argument("--ask", choices=("on", "off"), default="on")
    make.add_argument("--fallback", default="off")
    make.add_argument("--budget", choices=("on", "off"), default="off")
    make.add_argument("--budget-base", type=float, default=6)
    make.add_argument("--budget-per-entry", type=float, default=2)
    make.add_argument("--budget-patience", type=float, default=3)
    make.add_argument("--stamp", default="")

    show = sub.add_parser("parse", help="split an experiment name into its fields")
    show.add_argument("text")

    args = parser.parse_args()
    if args.command == "parse":
        e = parse(args.text)
        for field in ("dialect", "mode", "solver", "budget", "stamp"):
            print(f"{field:9s} {getattr(e, field)}")
        return 0
    print(name(dialect=args.dialect, solver=args.solver,
               environment=args.tools == "on", ask_user=args.ask == "on",
               fallback=args.fallback, budget=args.budget == "on",
               base=args.budget_base, per_entry=args.budget_per_entry,
               patience=args.budget_patience, stamp=args.stamp))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
