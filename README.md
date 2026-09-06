# ProcArena

ProcArena: the first benchmark to evaluate LLMs on NL-to-PL/SQL across multiple
development scenarios in both Direct and Interactive modes across PostgreSQL and Oracle.

ProcArena contains the benchmark data, the data construction pipeline, and the evaluation
code. In Direct mode, the model receives the full task specification. In Interactive mode,
some information is missing or changed, so the model must recover it by asking questions or
using tools.

This repository provides:

* a sample of five Direct tasks and five matching Interactive tasks from each scenario for
  PostgreSQL and Oracle
* PostgreSQL and Oracle databases for execution-based evaluation
* scripts for building tasks and evaluating models

> **Full benchmark release**
>
> This repository contains a small sample of ProcArena. It includes five tasks for each
> database and scenario, giving 80 tasks in each mode. The full paired corpus contains 940
> PostgreSQL tasks and 939 Oracle tasks in each mode. We will release the full corpus and
> the source data after the paper is accepted.

The sample tasks are copied directly from the full corpus. Generated runs are excluded
because they can be reproduced from the tasks and experiment settings.

---

## Benchmark structure

ProcArena has four stages:

| Stage | Input | Output |
| --- | --- | --- |
| **Base task** | A source record | A gold procedure, a complete prompt, and a call suite |
| **Direct task** | A base task | A scenario-specific prompt, supporting files, and grading rules |
| **Interactive task** | A Direct task | A task with missing or changed information and an oracle for recovering it |
| **Episode** | An Interactive task | A model interaction, tool calls, recovered information, and a final submission |

The implementation follows the same structure:

* `procarena/base/` builds base tasks.
* `procarena/single/` builds Direct tasks.
* `procarena/multi/` builds Interactive tasks.
* `procarena/episode/` runs and grades model interactions.

---

## Setup

```bash
uv sync
cp .env.example .env
scripts/link_corpus.sh
```

Add the required API keys and database passwords to `.env`. The last command links the
sample data to the run directories expected by the CLI:

```text
datasets/direct/<scenario>      -> results/singleturn/filtered-<scenario>
datasets/interactive/<scenario> -> results/multiturn/mtf-<scenario>
```

Run `scripts/link_corpus.sh` once after cloning the repository. The links allow commands
that use `--single-run filtered-a1` or `--multi-run mtf-a1` to find the sample data.

The setup above does not require a database. Start the database servers before running any
command that executes or grades PL/SQL:

```bash
scripts/start_databases.sh
.venv/bin/python -m procarena.cli check-db --dialect postgres --limit 3
```

Use `scripts/load_databases.sh <dialect> <port>` to load the database dumps into a new
instance. The PostgreSQL loader runs independently. The Oracle loader still depends on a
module from an earlier version of the project.

Run the offline test suite with:

```bash
.venv/bin/python -m pytest tests/ -q
```

---

## Dataset

The sample covers eight scenarios: `a1`, `a2`, `a3`, `a4`, `a5`, `b1`, `b3`, and `b4`.
Each scenario contains five PostgreSQL tasks and five Oracle tasks in both modes. Direct and
Interactive tasks use the same task IDs.

| Mode | Path | Sample | Full paired corpus | Contents |
| --- | --- | ---: | ---: | --- |
| Direct | `datasets/direct/<scenario>/tasks/<task_id>/` | 80 | 1,879 | `task.json` and any supporting files |
| Interactive | `datasets/interactive/<scenario>/tasks/<task_id>/` | 80 | 1,879 | `task.json`, `edits.json`, and perturbed supporting files |

B2 has Direct tasks but no matching Interactive corpus, so it is not included in this
paired sample.

The files required by `base build` are not included in this repository. The full release
will add 18 source files covering nine scenarios and two database dialects. Evaluation and
offline tests do not use these source files.

The `databases/` directory contains 211 PostgreSQL dumps and 198 Oracle schemas. Each task
records its dialect, so the evaluation code selects the correct database implementation.

---

## Evaluating a model

The experiment runner evaluates all eight scenarios and writes an aggregate report. It uses
Interactive mode by default.

```bash
# Interactive mode
.venv/bin/python scripts/run_experiment.py --solver MODEL_NAME --dialect postgres

# Direct mode
.venv/bin/python scripts/run_experiment.py --solver MODEL_NAME --dialect postgres --mode direct
```

Replace `MODEL_NAME` with a model name from your registry. Set `--dialect oracle` to
evaluate the Oracle tasks. Repeating a command resumes the same run and skips completed
tasks.

Results are written to `results/experiments/<experiment>/`. The naming convention is
described in [results/experiments/README.md](results/experiments/README.md).

Database ports come from `PROCARENA_PG_PORTS` and `PROCARENA_ORACLE_PORTS` in `.env`. The
runner assigns ports across scenarios to prevent concurrent tasks from sharing one database
instance. Direct mode also needs a running database because grading executes each submission.

To run and grade one scenario directly:

```bash
.venv/bin/python -m procarena.cli episode run \
  --multi-run mtf-a1 --run exp/a1 --run-root experiments
.venv/bin/python -m procarena.cli episode grade \
  --run exp/a1 --run-root experiments
```

---

## Building tasks

The sample tasks are ready for evaluation. You only need the construction pipeline when
building a new corpus. The first command also requires the source files from the full
release.

```bash
# Build base tasks.
.venv/bin/python -m procarena.cli base build \
  --dialect postgres --limit 3 --run pg27 --workers 14

# Build Direct tasks from a base run.
.venv/bin/python -m procarena.cli single build \
  --base-run pg27 --run st01 --workers 14

# Build Interactive tasks from a Direct run.
.venv/bin/python -m procarena.cli multi build \
  --single-run st01 --run mt01 --workers 8
```

The following checks do not call a model:

```bash
.venv/bin/python -m procarena.cli base   verify --run pg27
.venv/bin/python -m procarena.cli single verify --run st01
.venv/bin/python -m procarena.cli single check-b2 --run st01
.venv/bin/python -m procarena.cli multi  verify --run mt01
.venv/bin/python -m procarena.cli multi  tier --run mt01 --drop contradiction --into mt01-z0
.venv/bin/python -m procarena.cli base   report --run pg27
.venv/bin/python -m procarena.cli models --check
```

The build and episode commands support `--resume`. Completed tasks are skipped when a run
restarts. The `--cache` option reuses identical prompts and is intended for development.

Use `--dialect`, `--scenario`, `--limit`, and `--offset` to select tasks. Use `--task <id>`
to select one task. A limit applies separately to each dialect and scenario.

### Base tasks

| Stage | Output |
| --- | --- |
| S1 difficulty enhancement | `modified_plsql` |
| S2 prompt generation | `wellrounded_prompt` |
| S3 faithfulness check | Pass or drop |
| S4 call-suite generation | `calls` |

S4 runs after the faithfulness check, so rejected records do not require call-suite
generation.

### Direct tasks

| Stage | Purpose |
| --- | --- |
| T0 applicability | Check whether the task supports the selected scenario |
| T1 material build | Create the scenario-specific supporting files |
| T2 identity check | Verify that the supporting files match the gold procedure |
| T3 prompt reduction | Remove information already supplied by the supporting files |

T2 is the final correctness check for supporting files. A1 has no supporting files. Every
other scenario checks its materials against the gold procedure.

| Scenario | Material | Identity check |
| --- | --- | --- |
| A1 | No material | Confirm that the task has no material |
| A2 | Design document | Check that the document covers the gold procedure |
| A3 | Worked examples | Execute the examples against the gold procedure |
| A4 | Template and slot dictionary | Substitute the slots and recover the gold procedure |
| A5 | Component procedures | Confirm that the gold procedure calls each component |
| B1 | Earlier procedure and change request | Check that the earlier procedure was built and executed |
| B2 | Slower version of the gold procedure | Compare its output and execution time with the gold procedure |
| B3 | Buggy procedure and diagnostic | Reverse the mutation and recover the gold procedure |
| B4 | Procedure with a missing section | Insert the removed section and recover the gold procedure |

B3 submissions use a structured diff against the buggy procedure. This format requires the
model to repair the provided code. A1 only provides the request, so its prompt retains all
information needed to write the procedure.

A5 checks component calls in addition to execution results. B2 also measures performance on
tables scaled to about 10,000 rows. A B2 submission must produce the correct output and run
at least 1.1 times faster than the slow procedure without overlapping timing intervals.

### Interactive tasks

The Interactive pipeline hides, changes, or renames information from a Direct task. The
oracle records how to recover each changed item. All edits are reversible. The `multi verify`
command restores the Direct task and checks that the restored files match the parent task.
The `multi tier` command creates the `z = 0` tier by removing contradictions from `z = 1`.

---

## Repository layout

```text
procarena/
  base/       base-task construction
  single/     Direct-task construction and grading
  multi/      Interactive-task construction and verification
  episode/    model interaction, tools, and episode grading
  common/     shared configuration, database, and evaluation code
scripts/      corpus and experiment drivers
datasets/     sampled Direct and Interactive tasks
databases/    PostgreSQL dumps and Oracle schemas
tests/        offline tests
```

---

## Database isolation

Each evaluation uses an isolated database state.

* **PostgreSQL:** Each observation runs in a transaction that is always rolled back.
  Procedures are created in a worker-specific scratch schema.
* **Oracle:** Oracle commits `CREATE PROCEDURE` statements automatically, so transaction
  rollback cannot provide isolation. Each worker creates a private copy of the source schema
  and drops it after the run.

---

## Project status

| Area | Status |
| --- | --- |
| **PostgreSQL** | The full paired corpus contains 940 tasks in each mode. This repository includes 40 tasks in each mode. |
| **Oracle** | The full paired corpus contains 939 tasks in each mode. This repository includes 40 tasks in each mode. |
| **Scoring** | Each task and episode has an execution-accuracy score. Interactive episodes also record which oracle entries were recovered, when they were recovered, and which channel was used. B2 records speedup and work ratio. |
| **F3 fallback** | The `gold` and `snippet` simulators are implemented. The default `loc` simulator uses the requirement inventories stored with the corpus. |
