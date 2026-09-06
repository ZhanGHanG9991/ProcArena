"""The action budget: what each tool costs, and one task's ledger.

Multi-turn design 12 item 2 left the budget to the harness and required that "any budget
chosen later can be expressed against the oracle size rather than as a bare number"; this
is that budget.  One currency, priced per action, resolved per task as

    limit = base + per_entry * |oracle| + patience

which is BIRD-INTERACT's B = B_base + 2*m_amb + 2*lambda_pat with the oracle standing in
for the annotated ambiguities.  Two deliberate divergences from BIRD: `submit` costs
nothing, because here it is silent and terminal (design 5.3) -- there is no debugging
loop for a price to discourage, and preliminaries' own words are "submit consumes no
budget"; and there is no reward function -- the budget records and constrains, scoring
stays deferred (benchmark-design 7).

Zeroing every environment price in the table recovers the stakeholder-facing-only budget
of the paper's formulation; the default table is the BIRD-like unified economy.  Same
mechanism, two semantics, one config knob apart.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from math import ceil

# The default economy.  Environment probes at 0.5-1.0 follow BIRD's token-aware rule
# (get_schema returns the whole rendering, so it prices at 1.0; a single table line at
# 0.5); the two stakeholder channels price human attention at 2.0 apiece -- equal on
# purpose, because a cheaper selector would push solvers to spam shortlists and distort
# the very channel mix the record exists to measure.
DEFAULT_COSTS = {
    "get_schema": 1.0,
    "describe_table": 0.5,
    "sample_rows": 0.5,
    "compile_plsql": 0.5,
    "execute_scratch": 1.0,
    "reset_scratch": 0.5,
    "ask_user": 2.0,
    "ask_selector": 2.0,
    "submit": 0.0,
}
# A tool the table does not name (including the "no such tool" error path) prices at the
# token-aware default for a heavy call, so an unpriced action is never a free one.
UNKNOWN_COST = 1.0


def parse_costs(spec: str) -> dict[str, float]:
    """`"ask_user=2,sample_rows=0.5"` over the defaults. Unknown names are refused."""
    costs = dict(DEFAULT_COSTS)
    for part in (spec or "").split(","):
        part = part.strip()
        if not part:
            continue
        name, _, value = part.partition("=")
        name = name.strip()
        if name not in costs:
            raise SystemExit(f"--tool-costs names {name!r}, which is not a tool "
                             f"({', '.join(sorted(costs))})")
        try:
            costs[name] = float(value)
        except ValueError:
            raise SystemExit(f"--tool-costs gives {name!r} the non-number {value!r}") \
                from None
    return costs


@dataclass
class Budget:
    """One task's ledger. `charge` is the only way spend moves."""

    limit: float
    base: float
    per_entry: float
    patience: float
    rounding: int = 0
    fixed: bool = False           # limit came from --budget-limit, not the formula
    costs: dict = field(default_factory=lambda: dict(DEFAULT_COSTS))
    spent: float = 0.0
    by_tool: dict = field(default_factory=dict)
    wasted: dict = field(default_factory=lambda: {"gated": 0.0, "tool_error": 0.0})

    @classmethod
    def resolve(cls, *, oracle_size: int, base: float, per_entry: float,
                patience: float, limit_override: float | None = None,
                rounding: int = 0, costs: dict | None = None) -> "Budget":
        limit = (limit_override if limit_override is not None
                 else base + per_entry * oracle_size + patience)
        if rounding and limit_override is None:
            limit = ceil(limit / rounding) * rounding
        return cls(limit=float(limit), base=base, per_entry=per_entry,
                   patience=patience, rounding=rounding,
                   fixed=limit_override is not None,
                   costs=dict(costs) if costs else dict(DEFAULT_COSTS))

    @property
    def exhausted(self) -> bool:
        return self.spent >= self.limit

    def charge(self, tool: str) -> float:
        """Price one dispatched call, whatever becomes of it.

        Uniform on purpose: a failed `describe_table` still enumerates every table name
        in its error, and a compile error is a successful, informative probe -- outcomes
        are not a pricing category, so the charge lands before the arguments even parse.
        """
        cost = self.costs.get(tool, UNKNOWN_COST)
        self.spent = round(self.spent + cost, 6)
        self.by_tool[tool] = round(self.by_tool.get(tool, 0.0) + cost, 6)
        return cost

    def waste(self, kind: str, cost: float) -> None:
        """Itemize spend that bought nothing: a gated ask, a malformed call.

        Recorded, never discounted -- pricing by a harness classifier's verdict would
        turn F1's false-rejection rate into an invisible discount instead of a visible
        tax.  An off-oracle selector call is deliberately NOT waste: it buys a true
        answer, just not an oracle entry.
        """
        self.wasted[kind] = round(self.wasted.get(kind, 0.0) + cost, 6)

    def as_record(self) -> dict:
        return {"limit": self.limit, "base": self.base, "per_entry": self.per_entry,
                "patience": self.patience, "rounding": self.rounding,
                "spent": self.spent, "by_tool": dict(self.by_tool),
                "wasted": dict(self.wasted), "exhausted": self.exhausted}

    def policy(self) -> str:
        """A run-stable label for the condition string: the formula, not the resolved
        number, because the number varies with each task's oracle."""
        if self.fixed:
            return f"B{self.limit:g}"
        return (f"B{self.base:g}+{self.per_entry:g}L+{self.patience:g}"
                if self.per_entry else f"B{self.base + self.patience:g}")
