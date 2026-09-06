"""Every knob in one place, resolved once from .env plus the command line.

Section 9 of the design lists the configuration surface; this module is that table as
code.  Two rules it enforces that individual stages must not restate:

* Model *tier* per stage is design, not deployment.  S1/S2/S3-adjudicate/S4 run on the
  production model and S3-screen runs on the cheap one, and the pair is chosen here so a
  stage cannot quietly downgrade itself.  `--model` / `--screen-model` exist for smoke
  runs and are the only way to change them.
* Effort per stage is likewise fixed by the design (high everywhere except S4, which
  starts low and escalates).  DEEPSEEK_REASONING_EFFORT is deliberately NOT read as a
  global default: it would silently drag S4 up or S1 down.
"""

from __future__ import annotations

import os
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATASETS = ROOT / "datasets"
DATABASES = ROOT / "databases"
RESULTS = ROOT / "results"

# `datasets/` holds the benchmark as delivered, in two editions with matching task ids,
# plus the source corpus the base stage is built from.
#
#   direct/<sc>/tasks/<id>/       a single-turn task: full specification, no one to ask
#   interactive/<sc>/tasks/<id>/  the same task perturbed, plus the oracle to recover it
#   source/<dialect>_<sc>_final.json
#                                 the input to `base build`, one file per (dialect,
#                                 sub-scenario).  Not in the public tree -- see
#                                 datasets/source/README.md.
DIRECT_CORPUS = DATASETS / "direct"
INTERACTIVE_CORPUS = DATASETS / "interactive"
SOURCE_CORPUS = DATASETS / "source"

# One directory per construction stage, so "which stage produced this?" is answered by
# the path rather than by opening the file. `.llm_cache` sits above both: the same
# prompt asked twice is the same answer whichever stage asked it.
BASE_RESULTS = RESULTS / "base"
SINGLE_RESULTS = RESULTS / "singleturn"
MULTI_RESULTS = RESULTS / "multiturn"
# Episodes are not a construction stage -- they are a *run* of the built tasks -- but they
# earn a directory of their own for the same reason the stages do: which thing produced
# this file should be answered by the path.
EPISODE_RESULTS = RESULTS / "episodes"
# Probes are a run of the *simulator* rather than of the tasks: no solver, no database,
# and questions whose correct handling is known before they are asked.
PROBE_RESULTS = RESULTS / "probes"
CACHE = RESULTS / ".llm_cache"

DIALECTS = ("postgres", "oracle")
# Stable order, matching the taxonomy IDs in docs/benchmark-design.md 2.  All eleven:
# a1 and b2 were reserved until the corpus gained records for them (scripts/derive_datasets.py).
SCENARIOS = ("a1", "a2", "a3", "a4", "a5", "b1", "b2", "b3", "b4", "c1", "c2")

PRO = "deepseek-v4-pro"
FLASH = "deepseek-v4-flash"

@dataclass(frozen=True)
class Rates:
    """USD per million tokens for one model, with the input side split by cache state.

    Providers price a prompt token by what it cost *them*: a token served from the prefix
    cache is an order of magnitude cheaper than one the model had to read.  A single
    input rate therefore overstates the bill of anything that re-sends a growing prefix,
    which is precisely what a multi-turn episode is -- so the split is not a refinement
    here, it is the difference between a cost column that means something and one that
    does not.

    `cache_write` is the rate for tokens the provider charges a premium to *store*.  Most
    providers do not charge one (DeepSeek, OpenAI and Gemini bill a cache write at the
    ordinary input rate, which is the default below); Anthropic does, at 1.25x, and the
    field exists so that a solver pointed there is priced correctly rather than silently
    under-billed.
    """

    input: float                        # cache miss: the provider had to read it
    output: float
    cached_input: float = 0.0           # cache hit
    cache_write: float | None = None    # None = the ordinary input rate

    @property
    def write(self) -> float:
        return self.input if self.cache_write is None else self.cache_write


# USD per million tokens.  Used only for the run report; the design 10 carries the same
# numbers and the same caveat that DeepSeek published them with a "through 2026-08-16"
# qualifier -- these are that card, and its cache-hit rate is a tenth of its miss rate.
PRICES = {
    PRO: Rates(input=0.435, output=0.87, cached_input=0.0435),
    FLASH: Rates(input=0.14, output=0.28, cached_input=0.014),
}
NO_RATES = Rates(input=0.0, output=0.0, cached_input=0.0)


def rates_for(model: str) -> Rates:
    """The price card for a model, or a free one for a model nobody priced.

    An unpriced model reports zero rather than raising: the cost column is a convenience
    on top of the token counts, and a solver pointed at a model this table has never
    heard of should still produce a record with its tokens in it.
    """
    return PRICES.get(model, NO_RATES)


# When a provider reports no cache information at all, this is the share of input tokens
# assumed to have been cache hits.  Zero on purpose: pricing every input token at the
# miss rate makes the reported cost an honest upper bound, and `cache_source` in the
# record says "none" so an estimate is never mistaken for a measurement.  Set
# PROCARENA_CACHE_HIT_RATIO once a provider that stays silent has been measured.
CACHE_HIT_RATIO = 0.0


def load_env(path: Path | None = None) -> None:
    """Populate os.environ from .env without requiring python-dotenv.

    `setdefault`, so a real environment variable always beats the file -- that is how a
    smoke run overrides one setting without editing shared configuration.
    """
    path = path or ROOT / ".env"
    if not path.is_file():
        return
    for line in path.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, _, value = line.partition("=")
        os.environ.setdefault(key.strip(), _value(value.strip()))


def _value(raw: str) -> str:
    """A .env value, with a trailing comment removed only when it is outside quotes.

    The registry lines want an explanation next to them, and they are quoted, so the
    quote is what marks where the value ends.  An *unquoted* value is taken whole: a
    password is allowed to contain `#`, and guessing where it ends would corrupt it
    silently, which is the worst way for a credential to fail.
    """
    if raw[:1] in ("'", '"'):
        quote = raw[0]
        closing = raw.find(quote, 1)
        if closing != -1:
            return raw[1:closing]
        return raw[1:]
    return raw


def _int(name: str, default: int) -> int:
    raw = os.environ.get(name, "").strip()
    return int(raw) if raw else default


def _float(name: str, default: float) -> float:
    raw = os.environ.get(name, "").strip()
    return float(raw) if raw else default


@dataclass
class Config:
    """Resolved settings for one run."""

    # --- provider ---------------------------------------------------------------
    api_key: str = ""
    base_url: str = "https://api.deepseek.com"
    model: str = PRO           # S1, S2, S3-adjudicate, S4
    screen_model: str = FLASH  # S3-screen
    max_tokens: int = 65536
    timeout: float = 600.0
    max_inflight: int = 16
    max_retries: int = 5

    # --- pipeline (design 9) ----------------------------------------------------
    rounds: int = 2
    max_round_attempts: int = 3
    max_calls: int = 8
    min_calls: int = 4
    min_distinct_states: int = 4
    max_call_attempts: int = 3
    correction_loops: int = 1

    # --- single-turn construction (single-turn design 9) ------------------------
    base_run: str = ""            # which results/base/<run> the base tasks come from
    t1_effort: str = "high"
    t3_effort: str = "high"
    a3_demo_calls: int = 8
    a3_demo_attempts: int = 3
    a4_max_slot_share: float = 0.5
    # The fourth slot kind the design names for A4 (single design 4, A4): the column
    # an assignment writes to, not only the expression it writes.  Off by default so
    # the default pipeline is the designed one; on, it roughly doubles the blanks per
    # template without withholding a single value (`carve.expression_slots`).
    a4_target_slots: bool = False
    b1_anchor: str = "input"      # input | original | round1
    b3_mutations: str = "4:3"     # syntax:semantic, corpus parity is 4 syntax 3 semantic
    b3_draw_attempts: int = 4
    b4_hole_modes: str = "tail:45,hole:55"
    b4_max_hole_share: float = 0.6
    # A *floor* on the hole, and the size gate's minimum made configurable.  The cap
    # alone let `hole_share` run from 0.036 to 0.60 (mean 0.39 over 96 built tasks):
    # a third of the corpus was a hole small enough to fill from the lines around it.
    # Raising the floor is the same shape of knob as B3's mutation count -- nothing is
    # withheld, there is simply more code to write.
    b4_min_hole_share: float = 0.0
    b4_min_statements: int = 2
    c2_roundtrip: bool = True
    # Tier 1 of the C2 identity check needs the *counterpart* dialect's server, with the
    # same databases loaded. Off by default because a PostgreSQL run should not require a
    # working Oracle, and because tier 2 is the check that actually decides the record.
    c2_compile_source: bool = False
    material_retries: int = 2
    # A target handed to the prompt writer, never a gate.  Length is the thing that goes
    # wrong *second*: the first failure mode is a request nobody can build from, so the
    # writer is told to go over this rather than leave a reading open (single design 2b).
    prompt_budget_chars: int = 700
    # Which wording of the register T3 writes in (single/prompts.VARIANTS).  "full" is the
    # default and reproduces the previous behaviour exactly; the others exist so several
    # wordings can be measured against each other in one wall-clock window.
    prompt_variant: str = "full"
    # B2 (single-turn design 4, B2; 5).  The slow version must apply this many patterns
    # and run `b2_min_slowdown` times longer than the gold on data scaled to about
    # `b2_scale_rows` rows per table (the ladder steps down until the gold fits the
    # budget).  Grading then asks the candidate to beat the slow version it was handed by
    # `b2_min_speedup`.
    #
    # **The clock decides, on both sides.**  `work` -- the backend's deterministic counter
    # -- stays available as `--b2-criterion work` and is always *recorded*, but it is not
    # the default on either side, and it cannot be: PostgreSQL's counter is blind to the
    # degradation this scenario is built on (gold and slow version measured byte-identical
    # scans, tuples and writes on the one built PG task), so a `work` default would be
    # inert on half the corpus.
    #
    # **Both thresholds are 1.1, and neither is what makes the gate safe.**  The ratio is
    # a ratio of two medians, and a median of a handful of noisy samples is not a precise
    # number: measured spread on one procedure over its own repeats is 1.15x on PostgreSQL
    # and up to 7.5x on Oracle XE, so a 1.1 threshold sits inside the noise of the very
    # measurement it gates.  What makes it safe is `b2_require_separation`, below.
    b2_degradations: int = 2
    b2_min_slowdown: float = 1.1
    b2_min_speedup: float = 1.1
    b2_criterion: str = "time"    # time | work | both -- the clock by default
    b2_scale_rows: int = 10000
    b2_scale_budget: float = 5.0  # seconds the gold may take on the whole call suite
    # Odd, so the median is a measured sample rather than the mean of two, and larger than
    # the old 4 because a 4-sample median moves under a single outlier -- both built
    # Oracle tasks had one (a 6.08s draw among 3.2s runs, and a 0.35s draw among 2.3s).
    b2_repeats: int = 5
    # The build gate's real test: every measured run of the slow version was slower than
    # every measured run of the gold.  Distribution-free, needs no tuning, and it is what
    # a ratio threshold is a proxy for -- "do these two sets of measurements overlap?"
    # rather than "do these two point estimates differ?".  Replayed over the three built
    # tasks it admits the two at 2.14x and 1.97x and rejects the one at 1.12x, whose
    # samples interleave.  `--b2-no-separation` turns it off and leaves the bare ratio.
    b2_require_separation: bool = True

    # --- multi-turn construction (multi-turn design 10) -------------------------
    single_run: str = ""          # which results/singleturn/<run> the tasks come from
    p1_effort: str = "high"       # jargon injection
    p2_effort: str = "high"       # information masking
    p3_effort: str = "high"       # contradiction injection
    p5_effort: str = "high"       # the requirement inventory (multi/requirements.py)
    # P5 does not follow `--model` the way P1-P4 do.  It reads one procedure and writes a
    # dozen sentences about it, which is the cheap model's job, and the stage is run again
    # over whole corpora by `multi requirements` -- a default that quietly picked the
    # expensive model would make backfilling a run cost more than building it.
    p5_model: str = FLASH
    # P5 is the only stage that reads the gold in order to write something a solver may
    # eventually hear, so it can be skipped without costing the task anything: a record
    # without an inventory is complete, it just cannot be played with `--fallback loc`.
    build_requirements: bool = True
    # x, y and z. None means "use the profile's rule", which is the designed behaviour;
    # a number overrides it and is then subject to the budget rule below.
    jargon: int | None = None
    mask: int | None = None
    contradict: int | None = None
    max_perturbation_share: float = 0.35
    mask_marking: str = "silent"  # silent | marked
    announce: str = "generic"     # none | generic | counts
    # Design 4.1: one Flash call that tries to decode each coined term from the perturbed
    # document alone.  Off by default because it is a difficulty tuner, not a correctness
    # check -- a term it fails to decode may still be one a stronger solver knows.
    jargon_guess_gate: bool = False
    # --- knowledge injection: the P1 family (jargon, commonsense, reasoning) -----
    # The knowledge *budget* stays the profile's jargon rule; these knobs decide how that
    # budget is split across kinds -- per task, deterministically from the task id, so a
    # rebuild is the same task and the corpus as a whole carries a mix.
    knowledge_kinds: str = "jargon,commonsense,reasoning"
    knowledge_mix: str = "2:1:1"     # draw weights, jargon:commonsense:reasoning
    commonsense_cap: int = 1         # at most this many commonsense slots per task
    reasoning_cap: int = 1           # at most this many reasoning slots per task
    # Whether commonsense and reasoning get slots of their own instead of sharing the
    # jargon budget.  Off keeps the perturbation count exactly where the profile put it;
    # on is what makes 0.7 of each per task reachable on the small surfaces, at the cost
    # of a larger perturbation total (multi/pipeline.sample_knowledge).
    knowledge_additive: bool = False
    # The two probe gates. Both are the inverse of the jargon guess gate: a commonsense
    # compression a Flash call cannot decode is a mask in disguise, and a reasoning
    # compression a low-effort call cannot re-derive is one too. On by default because
    # here decodability is the *correctness* of the operator, not a difficulty tuner.
    commonsense_probe: bool = True
    reasoning_probe: bool = True
    # --- contradiction kind sampling ----------------------------------------------
    # The contradiction budget (usually 1) is drawn as requirement-internal (C) or
    # environment-schema (E) per task, seeded by the task id. E failing its gates falls
    # back to C, so a record never drops over the draw.
    contradiction_mix: str = "2:1"   # requirement-internal : environment-schema
    env_schema: bool = True          # allow the E-schema kind at all
    contradiction_kind: str = ""     # "" sampled | "requirement" | "env_schema" (forced)

    # --- episodes (user-simulator-and-toolkit design 7.4) -----------------------
    multi_run: str = ""           # which results/multiturn/<run> the tasks come from
    # The solver is the system under test and must be pointable anywhere; the simulator
    # runs on the benchmark's own credentials.  Empty means "the builder's settings".
    solver_model: str = FLASH   # the harness runs on one model; see PROCARENA_*_MODEL
    solver_base_url: str = ""
    solver_api_key: str = ""
    solver_effort: str = "high"
    max_steps: int = 60           # runaway guard, not a difficulty knob
    episode_timeout: float = 1800.0
    gate: bool = True             # F1
    # What answers a question F2 could not place.  `off` is the measurement; the other
    # three are separately reported conditions, because every answer any of them gives is
    # information the construction stage never recorded and never checked was required.
    #   loc      the requirement inventory, and nothing else (design 3.3a)
    #   gold     F3: the complete task, gold included, told not to quote code
    #   snippet  F3 with that instruction reversed -- the BIRD-INTERACT LOC baseline
    fallback: str = "off"         # off | loc | gold | snippet
    loc_mode: str = "generative"  # generative | extract
    selector: bool = True         # ask_selector
    selector_options: int = 5     # cnt, including the mandatory option 1
    simulator_model: str = FLASH  # F1 and F2
    selector_model: str = FLASH
    fallback_model: str = FLASH
    loc_model: str = FLASH        # the loc answer stage
    sample_rows_max: int = 20
    episodes_per_database: int = 1
    # What the solver is given. Both off is the designed single-turn setting; environment
    # on with ask_user off is the controlled comparison against a multi-turn run.
    environment: bool = True
    ask_user: bool = True
    # The action budget (episode/budget.py): limit = base + per_entry*|oracle| + patience,
    # actions priced per the table (--tool-costs overrides entries). Off by default; off
    # is byte-identical to the unbudgeted harness. Calibrated on the 29 measured -k
    # episodes: 14 + 2|L| + 6 squeezes the grind tail (spend 40-58) and leaves the
    # normal distribution alone.
    budget: bool = False
    budget_base: float = 14.0
    budget_per_entry: float = 2.0
    budget_patience: float = 6.0
    budget_limit: float | None = None
    budget_rounding: int = 0
    tool_costs: str = ""          # "ask_user=2,sample_rows=0.5"; empty = defaults

    # --- effort per stage -------------------------------------------------------
    s1_effort: str = "high"
    s2_effort: str = "high"
    s3_screen_effort: str = "high"
    s3_adjudicate_effort: str = "high"
    s4_effort: str = "low"
    s4_escalated_effort: str = "high"

    # --- database ---------------------------------------------------------------
    statement_timeout_ms: int = 30000

    # NOT part of design 2.3, and off by default so the default pipeline is exactly the
    # designed one. When on, S1 additionally checks that the procedure it just accepted
    # actually runs, and retries the round with the database's own error as feedback.
    # See README "Gold execution check" for the measurement that motivates it.
    verify_gold: bool = False

    # --- run mechanics ----------------------------------------------------------
    workers: int = 8
    cache: bool = False        # on for iteration, off for production (design 9)
    run_dir: Path = field(default_factory=lambda: RESULTS / "unnamed")
    # Only consulted for a provider that reports no cache information; see CACHE_HIT_RATIO.
    cache_hit_ratio: float = CACHE_HIT_RATIO

    @classmethod
    def from_env(cls) -> "Config":
        load_env()
        # The registry reads os.environ, so it has to be built after .env lands in it and
        # not at import time.  Refreshing here also means a test that edits the
        # environment and calls from_env() again sees its own registry.
        from . import models
        models.registry(refresh=True)

        def _model(name: str, default: str) -> str:
            return os.environ.get(name, "").strip() or default

        # DEEPSEEK_MODEL is still read so an existing .env keeps working; PROCARENA_*_MODEL
        # is the name to use now, because the value is an alias and may be any provider.
        build = _model("PROCARENA_BUILD_MODEL", _model("DEEPSEEK_MODEL", PRO))
        # Every module the *harness* runs shares one default, and it is the cheap one.
        # They used to split -- match on Flash, adjudicate on Pro -- on the reasoning that
        # a wrong Selector index is a lie rather than a miss.  One default is what the
        # benchmark is run with now: these are bounded jobs over material that is already
        # in front of them, and a run that costs less is a run that is repeated.
        harness = _model("PROCARENA_SIMULATOR_MODEL", _model("PROCARENA_SCREEN_MODEL", FLASH))
        return cls(
            api_key=os.environ.get("DEEPSEEK_API_KEY", "").strip(),
            base_url=os.environ.get("DEEPSEEK_BASE_URL", "https://api.deepseek.com").strip(),
            model=build,
            screen_model=_model("PROCARENA_SCREEN_MODEL", FLASH),
            solver_model=_model("PROCARENA_SOLVER_MODEL", build),
            simulator_model=harness,
            selector_model=_model("PROCARENA_SELECTOR_MODEL", harness),
            fallback_model=_model("PROCARENA_FALLBACK_MODEL", harness),
            loc_model=_model("PROCARENA_LOC_MODEL", harness),
            p5_model=_model("PROCARENA_P5_MODEL", harness),
            max_tokens=_int("DEEPSEEK_MAX_TOKENS", 65536),
            timeout=_float("DEEPSEEK_TIMEOUT", 600.0),
            max_inflight=_int("DEEPSEEK_MAX_INFLIGHT", 16),
            max_retries=_int("LLM_MAX_RETRIES", 5),
            statement_timeout_ms=_int("PROCARENA_STATEMENT_TIMEOUT_MS", 30000),
            cache_hit_ratio=_float("PROCARENA_CACHE_HIT_RATIO", CACHE_HIT_RATIO),
        )

    def __repr__(self) -> str:
        """Redacted: a Config lands in log lines and crash tracebacks, and the API key
        is the one field on it that must never be written anywhere."""
        fields = ", ".join(
            f"{name}={'<redacted>' if name == 'api_key' else getattr(self, name)!r}"
            for name in self.__dataclass_fields__
        )
        return f"Config({fields})"

    def effort_for_call_attempt(self, attempt: int) -> str:
        """S4 starts cheap and escalates once it has had to retry (design 5)."""
        return self.s4_effort if attempt == 1 else self.s4_escalated_effort
