#!/usr/bin/env bash
# Load the spider corpus into one database instance.
#
# scripts/start_databases.sh only creates empty containers; every instance needs its own
# copy of the data, because a worker pinned to port N can only see what is on port N.
#
#   scripts/load_databases.sh postgres 5533            # all 211 databases
#   scripts/load_databases.sh postgres 5533 farm phone_1   # only these
#   scripts/load_databases.sh oracle 1622              # all 198 schemas (slow: ~1h)
#   scripts/load_databases.sh oracle 1622 farm         # only this one
#
# PostgreSQL is loaded with psql inside the target container, so no host client is needed.
# Oracle delegates to benchmark_generation.utils.oracle_utils, which takes --host/--port.
#
# STATUS on feat/base-task-build: the postgres path works standalone. The oracle path
# does NOT -- benchmark_generation/ was removed in the reset commit, so `load_databases.sh
# oracle` fails with ModuleNotFoundError until the rebuild restores that module. Both
# instances are already fully loaded (212 pg databases / 202 oracle schemas), so this
# script is only needed to repair a database a pipeline run has mutated.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="$ROOT/.env"
PG_DUMPS="$ROOT/databases/postgres_databases"

env_value() {
  local key="$1" line=""
  if [ -f "$ENV_FILE" ]; then
    line="$(grep -E "^${key}=" "$ENV_FILE" | tail -1 || true)"
  fi
  line="${line#*=}"
  line="${line#\"}"; line="${line%\"}"
  line="${line#\'}"; line="${line%\'}"
  printf '%s' "$line"
}

PG_USER="${PROCARENA_PG_USER:-$(env_value PROCARENA_PG_USER)}"; PG_USER="${PG_USER:-postgres}"
PG_PASSWORD="${PROCARENA_PG_PASSWORD:-$(env_value PROCARENA_PG_PASSWORD)}"

usage() { sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//'; exit 1; }

container_for_port() {
  local port="$1"
  docker ps --format '{{.Names}} {{.Ports}}' | awk -v p=":$port->" '$0 ~ p {print $1; exit}'
}

load_postgres() {
  local port="$1"; shift
  local container names total=0 index=0
  [ -n "$PG_PASSWORD" ] || { echo "PROCARENA_PG_PASSWORD is missing from .env" >&2; exit 2; }
  container="$(container_for_port "$port")"
  [ -n "$container" ] || { echo "no running container publishes port $port" >&2; exit 1; }

  if [ "$#" -gt 0 ]; then
    names=("$@")
  else
    # No `mapfile`: macOS ships bash 3.2, where it does not exist.
    names=()
    while IFS= read -r line; do names+=("$line"); done < <(
      find "$PG_DUMPS" -maxdepth 1 -name '*.sql' -exec basename {} .sql \; | sort
    )
  fi
  total=${#names[@]}
  echo "[load] postgres :$port ($container) <- $total database(s)"

  for name in "${names[@]}"; do
    index=$((index + 1))
    local dump="$PG_DUMPS/$name.sql"
    if [ ! -f "$dump" ]; then echo "  [$index/$total] $name -- no dump, skipped"; continue; fi
    docker exec -e PGPASSWORD="$PG_PASSWORD" "$container" \
      psql -U "$PG_USER" -d postgres -v ON_ERROR_STOP=0 -q \
      -c "DROP DATABASE IF EXISTS \"$name\";" -c "CREATE DATABASE \"$name\";" >/dev/null 2>&1
    docker exec -i -e PGPASSWORD="$PG_PASSWORD" "$container" \
      psql -U "$PG_USER" -d "$name" -q >/dev/null 2>&1 < "$dump"
    if [ $((index % 20)) -eq 0 ] || [ "$index" -eq "$total" ]; then
      echo "  [$index/$total] $name"
    fi
  done
  echo "[load] postgres :$port done"
}

load_oracle() {
  local port="$1"; shift
  local py="$ROOT/.venv/bin/python"
  [ -x "$py" ] || py=python3
  echo "[load] oracle :$port -- delegating to benchmark_generation.utils.oracle_utils"
  if [ "$#" -gt 0 ]; then
    for name in "$@"; do
      (cd "$ROOT" && "$py" -m benchmark_generation.utils.oracle_utils \
        --host 127.0.0.1 --port "$port" --database "$name")
    done
  else
    (cd "$ROOT" && "$py" -m benchmark_generation.utils.oracle_utils --host 127.0.0.1 --port "$port")
  fi
}

case "${1:-}" in
  postgres) shift; load_postgres "${1:?which port?}" "${@:2}" ;;
  oracle)   shift; load_oracle "${1:?which port?}" "${@:2}" ;;
  *)        usage ;;
esac
