"""The episode loop: one solver, nine tools, and a record of what it learned.

The solver drives.  The loop's only jobs are to run the tool it asked for, to keep the
message list, and to stop -- on `submit`, on the step cap, or on the clock.  Termination
without a submission is a result, not an error.

Two things here are deliberate and easy to get wrong:

* **the step cap is a runaway guard, not a difficulty knob** (design 3.5).  There is no
  budget on questions, and a solver that spends thirty steps reading the database has not
  broken a rule;
* **a turn with no tool call is nudged, not killed.**  A model sometimes narrates instead
  of acting; three narrations in a row is a stuck episode, one is a hiccup.
"""

from __future__ import annotations

import time
from dataclasses import dataclass

from ..common.journal import Journal
from ..common.llm import Client, ProviderError
from ..single import grading
from . import budget as budget_module
from . import prompts, tokens as tokens_module, tools
from .selector import Selector
from .simulator import Simulator
from .transcript import Transcript

MAX_SILENT_TURNS = 3
NUDGE = ("Use one of the tools, or call `submit` with your final answer. "
         "Replying with text alone does nothing.")


@dataclass
class Settings:
    max_steps: int = 60
    episode_timeout: float = 1800.0
    gate: bool = True
    # off | loc | gold | snippet -- see simulator.py. Anything but `off` is a separately
    # reported condition, and `_condition` says so in the name.
    fallback: str = "off"
    loc_mode: str = "generative"
    selector: bool = True
    selector_options: int = 5
    sample_rows_max: int = 20
    # The two conditions a single-turn task is played in. `environment` off leaves only
    # `submit`, which is the designed single-turn setting; `ask_user` off with the
    # environment on is the controlled comparison against a multi-turn run, holding the
    # tools constant so the difference is the missing information and nothing else.
    environment: bool = True
    ask_user: bool = True
    # The action budget (episode/budget.py). Off by default, and off means byte-identical
    # to the unbudgeted harness: no prompt block, no trailers, no record key.
    budget: bool = False
    budget_base: float = 14.0
    budget_per_entry: float = 2.0
    budget_patience: float = 6.0
    budget_limit: float | None = None    # absolute override, for pinned comparisons
    budget_rounding: int = 0
    tool_costs: dict | None = None       # None = budget_module.DEFAULT_COSTS
    solver_model: str = ""
    solver_effort: str = "high"
    simulator_model: str = ""
    selector_model: str = ""
    fallback_model: str = ""
    loc_model: str = ""
    simulator_effort: str = "high"


@dataclass
class Recovery:
    """One oracle entry's fate over the episode."""

    id: str
    op: str
    revealed_at: int | None = None
    via: str = ""
    suppressed: int = 0
    refuted: int = 0

    def as_record(self) -> dict:
        return {"id": self.id, "op": self.op, "revealed_at": self.revealed_at,
                "via": self.via or None, "suppressed": self.suppressed,
                "refuted": self.refuted}


class Episode:
    def __init__(self, task, session, *, solver: Client, harness: Client,
                 journal: Journal, transcript: Transcript,
                 settings: Settings) -> None:
        self.task = task
        self.session = session
        self.solver = solver
        self.journal = journal
        self.transcript = transcript
        self.settings = settings
        self.simulator = Simulator(
            task, harness, journal, gate=settings.gate, fallback=settings.fallback,
            loc_mode=settings.loc_mode,
            model=settings.simulator_model, fallback_model=settings.fallback_model,
            loc_model=settings.loc_model, effort=settings.simulator_effort)
        asking = settings.environment and settings.ask_user
        self.selector = Selector(
            task, harness, journal, self.simulator._match,
            model=settings.selector_model, effort=settings.simulator_effort,
            cnt=settings.selector_options) if (settings.selector and asking) else None

        self.recovery = {entry.id: Recovery(entry.id, entry.op) for entry in task.oracle}
        self.counts: dict = {}
        self.questions = {"ask_user": 0, "gated": 0, "ask_selector": 0, "off_oracle": 0}
        self.fallback_answers = 0
        self.loc = {"answers": 0, "refused": 0, "blocked": 0, "none": 0}
        self.loc_items: set = set()
        self.step = 0
        self.submitted: str | None = None
        self.submission_error = ""
        self.termination = ""
        self.final_warning = False
        self.warning_reason = ""
        self.budget = budget_module.Budget.resolve(
            oracle_size=len(task.oracle), base=settings.budget_base,
            per_entry=settings.budget_per_entry, patience=settings.budget_patience,
            limit_override=settings.budget_limit, rounding=settings.budget_rounding,
            costs=settings.tool_costs) if settings.budget else None

    # --- the loop -------------------------------------------------------------
    def run(self) -> dict:
        instruction = grading.instruction(self.task.grading)
        schemas = tools.schemas(selector=bool(self.selector),
                                sample_max=self.settings.sample_rows_max,
                                submission=instruction,
                                environment=self.settings.environment,
                                ask_user=self.settings.ask_user)
        offered = [item["function"]["name"] for item in schemas]
        messages = [{"role": "user",
                     "content": prompts.solver_prompt(
                         self.task, instruction,
                         max_steps=self.settings.max_steps,
                         environment=self.settings.environment,
                         ask_user=self.settings.ask_user,
                         budget=self.budget, offered=offered)}]
        started = time.time()
        silent = 0

        while True:
            # The budget is the designed constraint and outranks the runaway guard, so it
            # is checked first and its name survives into `termination`.  Both end the
            # same way: one last submit-only turn, because ending silently was measured
            # to leave a solver mid-verification with a working answer it never handed
            # over.
            depleted = ("budget" if self.budget is not None and self.budget.exhausted
                        else "max_steps" if self.step >= self.settings.max_steps
                        else "")
            if depleted:
                if self.final_warning:
                    self.termination = self.warning_reason or depleted
                    break
                self.final_warning = True
                self.warning_reason = depleted
                schemas = tools.schemas(selector=False,
                                        sample_max=self.settings.sample_rows_max,
                                        submission=instruction, environment=False)
                messages.append({"role": "user",
                                 "content": (prompts.BUDGET_WARNING
                                             if depleted == "budget"
                                             else prompts.FINAL_WARNING)})
                self.transcript.step(step=self.step, actor="harness",
                                     result=("budget exhausted: submit-only turn"
                                             if depleted == "budget"
                                             else "final warning: submit-only turn"))
            if time.time() - started > self.settings.episode_timeout:
                self.termination = "timeout"
                break
            label = f"solver.s{self.step + 1}"
            try:
                turn = self.solver.converse(messages, schemas,
                                            model=self.settings.solver_model or None,
                                            effort=self.settings.solver_effort,
                                            label=label)
            except ProviderError as error:
                # The attempts still billed, and this is the episode where the bill is
                # worst; booking them keeps the token block honest about a failure.
                for burned in error.wasted:
                    self.journal.usage(burned, stage="solver", label=label, wasted=True)
                self.termination = "provider_error"
                self.transcript.step(step=self.step + 1, actor="harness",
                                     error=str(error))
                break
            # The solver's own calls, in the same trace as the harness's. Nothing else
            # records them, which is why the episode had no token statistics at all.
            self.journal.call("solver", turn, label=label)

            messages.append(turn.raw)
            if not turn.tool_calls:
                silent += 1
                self.step += 1
                self.transcript.step(step=self.step, actor="solver", tool="",
                                     result=turn.text[:2000])
                if silent >= MAX_SILENT_TURNS:
                    self.termination = "no_tool_calls"
                    break
                messages.append({"role": "user", "content": NUDGE})
                continue

            silent = 0
            terminal = False
            for call in turn.tool_calls:
                self.step += 1
                outcome = self._dispatch(call)
                text = outcome.text
                if self.budget is not None and not outcome.terminal:
                    # The awareness trailer: what a planned-around budget requires.  The
                    # transcript keeps the raw result; only the solver sees the trailer.
                    text = (f"{text}\n[budget: {self.budget.spent:g} of "
                            f"{self.budget.limit:g} spent]")
                messages.append({"role": "tool", "tool_call_id": call.id,
                                 "content": text})
                terminal = terminal or outcome.terminal
            if terminal:
                self.termination = "submit"
                break

        return self._record(time.time() - started)

    # --- one tool call --------------------------------------------------------
    def _dispatch(self, call) -> tools.Outcome:
        self.counts[call.name] = self.counts.get(call.name, 0) + 1
        # Charged before the arguments even parse: outcomes are not a pricing category
        # (a failing describe_table still enumerates every table name in its error).
        cost = self.budget.charge(call.name) if self.budget is not None else 0.0
        try:
            payload = tools.arguments(call.arguments)
            outcome = self._run(call.name, payload)
        except tools.ToolError as error:
            outcome = tools.Outcome(f"error: {error}", {"tool_error": str(error)})
        except NotImplementedError as error:
            outcome = tools.Outcome(f"error: {error}", {"tool_error": str(error)})
        if self.budget is not None and cost:
            if outcome.meta.get("tool_error"):
                self.budget.waste("tool_error", cost)
            elif outcome.meta.get("gated"):
                self.budget.waste("gated", cost)
        extra = {"spent": self.budget.spent} if self.budget is not None else {}
        self.transcript.step(step=self.step, actor="tool", tool=call.name,
                             args=_trim(call.arguments), result=_trim(outcome.text),
                             **outcome.meta, **extra)
        return outcome

    def _run(self, name: str, payload: dict) -> tools.Outcome:
        if name == "get_schema":
            return tools.Outcome(self.task.db_context.get("schema_text", ""))

        if name == "describe_table":
            return tools.Outcome(tools.table_line(
                self.task.db_context.get("schema_text", ""), payload.get("table", "")))

        if name == "sample_rows":
            limit = payload.get("limit") or self.settings.sample_rows_max
            try:
                limit = max(1, min(int(limit), self.settings.sample_rows_max))
            except (TypeError, ValueError):
                limit = self.settings.sample_rows_max
            rows = self.session.sample(str(payload.get("table", "")), limit)
            return tools.Outcome(tools.render_rows(rows))

        if name == "ask_user":
            return self._ask_user(str(payload.get("question", "")))

        if name == "ask_selector":
            return self._ask_selector(payload)

        if name == "compile_plsql":
            code = str(payload.get("code", "")).strip()
            if not code:
                raise tools.ToolError("no code to compile")
            result = self.session.compile(code)
            text = "compiled" if result["ok"] else f"compile error: {result['error']}"
            return tools.Outcome(text, {"compiled": result["ok"]})

        if name == "execute_scratch":
            sql = str(payload.get("sql", "")).strip()
            if not sql:
                raise tools.ToolError("no SQL to run")
            return tools.Outcome(tools.render_rows(self.session.execute(sql)))

        if name == "reset_scratch":
            self.session.reset()
            return tools.Outcome("reset")

        if name == "submit":
            return self._submit(payload)

        raise tools.ToolError(f"no such tool: {name}")

    # --- the two channels that cost the oracle --------------------------------
    def _ask_user(self, question: str) -> tools.Outcome:
        answer = self.simulator.ask(question, step=self.step)
        if not answer.admitted:
            self.questions["gated"] += 1
            return tools.Outcome(answer.text, {"gated": True, "reason": answer.reason})

        self.questions["ask_user"] += 1
        for entry_id in answer.revealed:
            self._reveal(entry_id, "ask_user")
        for entry_id in answer.suppressed:
            if entry_id in self.recovery:
                self.recovery[entry_id].suppressed += 1
        self.fallback_answers += answer.fallback_answers
        self.loc["answers"] += answer.loc_answers
        self.loc["refused"] += answer.loc_refused
        self.loc["blocked"] += answer.loc_blocked
        self.loc["none"] += answer.loc_none
        self.loc_items.update(answer.loc_items)
        meta = {"revealed": answer.revealed, "suppressed": answer.suppressed,
                "unmatched": answer.unmatched, "fallback": answer.fallback_answers}
        if self.settings.fallback == "loc":
            meta["loc"] = {"answers": answer.loc_answers, "refused": answer.loc_refused,
                           "blocked": answer.loc_blocked, "none": answer.loc_none,
                           "items": answer.loc_items}
        return tools.Outcome(answer.text, meta)

    def _ask_selector(self, payload: dict) -> tools.Outcome:
        if self.selector is None:
            raise tools.ToolError("ask_selector is not available in this run")
        options = payload.get("options")
        if not isinstance(options, list) or not options:
            raise tools.ToolError("options must be a non-empty list of readings")
        choice = self.selector.choose(str(payload.get("question", "")), options,
                                      step=self.step)
        self.questions["ask_selector"] += 1
        if choice.status == "off_oracle":
            self.questions["off_oracle"] += 1
        elif choice.status == "revealed":
            self._reveal(choice.entry_id, "ask_selector")
        elif choice.status == "refuted" and choice.entry_id in self.recovery:
            self.recovery[choice.entry_id].refuted += 1
        return tools.Outcome(str(choice.index), {
            "index": choice.index, "options": choice.options,
            "entry": choice.entry_id or None, "status": choice.status,
            "conflict_noted": choice.conflict_noted})

    def _reveal(self, entry_id: str, via: str) -> None:
        record = self.recovery.get(entry_id)
        if record is not None and record.revealed_at is None:
            record.revealed_at, record.via = self.step, via

    # --- submission -----------------------------------------------------------
    def _submit(self, payload: dict) -> tools.Outcome:
        answer = payload.get("answer")
        if answer is None or not str(answer).strip():
            raise tools.ToolError("submit needs an answer")
        if self.submitted is not None:
            raise tools.ToolError("you have already submitted; the task is over")
        self.submitted = str(answer)
        # Checked here only so the record carries it. The solver is told nothing either
        # way -- design 5.3: silent about form as well as content.
        _, problem = grading.normalise(self.task.record, self.submitted,
                                       self.task.materials)
        self.submission_error = problem
        form = (self.task.grading or {}).get("submission", "procedure")
        self.transcript.submission(self.submitted, form=form)
        return tools.Outcome("received", {"submitted": True,
                                          "malformed": bool(problem)}, terminal=True)

    # --- the summary ----------------------------------------------------------
    def _record(self, seconds: float) -> dict:
        asked = self.questions["ask_user"] + self.questions["ask_selector"]
        revealed = sum(1 for item in self.recovery.values()
                       if item.revealed_at is not None)
        settings = self.settings
        return {
            "task_id": self.task.task_id,
            "scenario": self.task.scenario,
            "dialect": self.task.dialect,
            "stage": self.task.stage,
            "tier": self.task.tier,
            "condition": _condition(settings),
            **({"budget": self.budget.as_record()}
               if self.budget is not None else {}),
            "multi_run": self.task.multi_turn.get("run", ""),
            "single_run": self.task.multi_turn.get("single_run", ""),
            "single_task": self.task.multi_turn.get("single_task", ""),
            "solver": {"model": settings.solver_model, "effort": settings.solver_effort,
                       "max_steps": settings.max_steps},
            "simulator": {"asking": "on" if (settings.environment and settings.ask_user)
                                    else "off",
                          "gate": "on" if settings.gate else "off",
                          "match_model": settings.simulator_model,
                          "fallback": settings.fallback,
                          **({"loc_mode": settings.loc_mode}
                             if settings.fallback == "loc" else {}),
                          "selector": "on" if settings.selector else "off",
                          "selector_options": settings.selector_options},
            "steps": self.step,
            "tokens": tokens_module.block(self.journal.tokens,
                                          cached_calls=self.journal.cached_calls),
            "final_warning": self.final_warning,
            "seconds": round(seconds, 1),
            "questions": dict(self.questions),
            "recovery": [item.as_record() for item in self.recovery.values()],
            "recovered": revealed,
            "oracle_size": len(self.recovery),
            "entries_per_question": round(revealed / asked, 2) if asked else 0.0,
            "fallback_answers": self.fallback_answers,
            # Only under the condition that produces it: a key that is present and zero
            # everywhere else reads as "measured, and it was nothing".
            **({"loc": {**self.loc, "items_used": sorted(self.loc_items),
                        "inventory_size": len(self.task.available_requirements())}}
               if self.settings.fallback == "loc" else {}),
            "tools": dict(self.counts),
            "termination": self.termination,
            "submitted": self.submitted is not None,
            "submission_malformed": bool(self.submission_error),
            "submission_error": self.submission_error,
        }


def _condition(settings: Settings) -> str:
    """A short name for what the solver was given, so two runs never look alike by accident.

    The budget suffix names the *policy*, not a resolved number: per-task limits vary
    with the oracle size, and the manifest copies one condition string for the run.
    """
    if not settings.environment:
        return "submit-only"
    name = "tools+ask" if settings.ask_user else "tools-only"
    if settings.fallback != "off":
        # A fallback answers what the oracle does not cover, so a run with one is not the
        # same experiment as a run without one.  It used not to reach the condition name
        # at all, which left the two pooled in any report that grouped by condition.
        name += f"+{settings.fallback}"
        if settings.fallback == "loc" and settings.loc_mode != "generative":
            name += f"-{settings.loc_mode}"
    if settings.budget:
        policy = budget_module.Budget.resolve(
            oracle_size=0, base=settings.budget_base,
            per_entry=settings.budget_per_entry, patience=settings.budget_patience,
            limit_override=settings.budget_limit,
            rounding=settings.budget_rounding).policy()
        name += f"@{policy}"
    return name


def _trim(text: str, limit: int = 4000) -> str:
    text = text or ""
    return text if len(text) <= limit else text[:limit] + f"... (+{len(text) - limit})"
