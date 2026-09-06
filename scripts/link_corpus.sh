#!/usr/bin/env bash
# Make the delivered corpora addressable as runs.
#
# The corpora ship under `datasets/direct/<sc>` and `datasets/interactive/<sc>`, because
# that is what they are: a deliverable, versioned apart from any run.  The CLI, on the
# other hand, addresses everything as a *run* under `results/<stage>/<name>`, since that
# is the layout resume, grading and reporting all assume.  A symlink is the whole of the
# join:
#
#   results/singleturn/filtered-a1  ->  ../../datasets/direct/a1
#   results/multiturn/mtf-a1        ->  ../../datasets/interactive/a1
#
# so `--single-run filtered-a1` and `--multi-run mtf-a1` work with no copy and no flag,
# which is exactly what scripts/run_experiment.py's `--single-corpus` / `--corpus`
# defaults expect.
#
#   scripts/link_corpus.sh          # create the links (idempotent)
#   scripts/link_corpus.sh --check  # report what is and is not linked, change nothing
#
# The links are relative, so moving or copying the repository keeps them valid.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCENARIOS=(a1 a2 a3 a4 a5 b1 b3 b4)
CHECK=0
[ "${1:-}" = "--check" ] && CHECK=1

link() {
  local corpus="$1" stage="$2" prefix="$3" scenario="$4"
  local source="$ROOT/$corpus/$scenario"
  local target="$ROOT/results/$stage/$prefix-$scenario"

  if [ ! -d "$source" ]; then
    printf '  %-28s missing corpus %s\n' "$prefix-$scenario" "$corpus/$scenario"
    return 0
  fi
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    printf '  %-28s SKIP: a real directory is already there\n' "$prefix-$scenario"
    return 0
  fi
  if [ "$CHECK" = 1 ]; then
    if [ -L "$target" ]; then
      printf '  %-28s -> %s\n' "$prefix-$scenario" "$(readlink "$target")"
    else
      printf '  %-28s not linked\n' "$prefix-$scenario"
    fi
    return 0
  fi
  mkdir -p "$ROOT/results/$stage"
  ln -sfn "../../$corpus/$scenario" "$target"
  printf '  %-28s -> ../../%s/%s\n' "$prefix-$scenario" "$corpus" "$scenario"
}

echo "single-turn  (results/singleturn/filtered-<sc>)"
for scenario in "${SCENARIOS[@]}"; do
  link datasets/direct singleturn filtered "$scenario"
done

echo "multi-turn   (results/multiturn/mtf-<sc>)"
for scenario in "${SCENARIOS[@]}"; do
  link datasets/interactive multiturn mtf "$scenario"
done
