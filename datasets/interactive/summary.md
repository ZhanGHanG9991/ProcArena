# PostgreSQL interactive corpus — 5-task sample

**This is a sample, not the corpus.** Five PostgreSQL tasks per sub-scenario, 40 in all, drawn from
the 940-task delivered corpus by the deterministic ordering recorded in
[`../SAMPLE.json`](../SAMPLE.json).  **The full 940-task corpus is released once the paper
is accepted** -- see the notice at the top of [`../../README.md`](../../README.md). The
same directories also contain 40 Oracle tasks sampled from the 939-task paired Oracle
corpus; [`../SAMPLE.json`](../SAMPLE.json) records both dialects.

Each task is a **reversible perturbation** of the single-turn task named in its
`multi_turn.single_task` field.  Every task passed `procarena multi verify`: reverting its
edit log reproduces the single-turn parent byte for byte, its oracle is well-formed, and
the reference submission still passes EX.

Built with builder-model/high, `--knowledge-mix 1:2:2 --knowledge-additive`.  Full build
provenance is in [`manifest.json`](manifest.json).

## What was injected

Per-task counts of each perturbation operator, over the 40 tasks kept here.  These are
sample statistics; they track the full corpus closely (jargon 1.65 vs 1.67, mask 1.93 vs
1.91, 5.8 oracle entries per task in both), but the corpus-level figures ship with the
full release.

| scenario | tasks | J jargon | S commonsense | R reasoning | M mask | C contradiction | E env | per task |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| a1 | 5 | 1.80 | 0.80 | 1.00 | 2.00 | 0.60 | 0.40 | 6.6 |
| a2 | 5 | 3.80 | 0.80 | 0.40 | 3.00 | 0.60 | 0.40 | 9.0 |
| a3 | 5 | 2.20 | 0.80 | 1.00 | 2.00 | 0.60 | 0.40 | 7.0 |
| a4 | 5 | 1.00 | 0.00 | 0.00 | 2.00 | 0.60 | 0.40 | 4.0 |
| a5 | 5 | 1.20 | 1.00 | 0.40 | 1.40 | 0.40 | 0.60 | 5.0 |
| b1 | 5 | 2.20 | 0.80 | 1.00 | 2.00 | 0.80 | 0.20 | 7.0 |
| b3 | 5 | 0.00 | 0.00 | 0.00 | 2.00 | 0.00 | 1.00 | 3.0 |
| b4 | 5 | 1.00 | 1.00 | 1.00 | 1.00 | 0.80 | 0.20 | 5.0 |
| **total** | **40** | **1.65** | **0.65** | **0.60** | **1.93** | **0.55** | **0.45** | **5.8** |

A4 and B3 take no knowledge kinds by profile design (A4's shared-term machinery is
jargon-specific; B3 sets its knowledge count to zero), so their S and R are zero.

## Layout

```
datasets/interactive/<scenario>/tasks/<task_id>/
    task.json            the perturbed task, its oracle, and the requirement inventory
    edits.json           the layered edit log -- reverting it reproduces the parent
    <materials>          the perturbed documents the solver is given
```

`task.json`'s `multi_turn.single_run` / `single_task` name the parent; the ids coincide
today but the fields are what a comparison should read.

Task ids are one-to-one with `datasets/direct/<scenario>/tasks/`, so the two editions pair
task by task without a join.
