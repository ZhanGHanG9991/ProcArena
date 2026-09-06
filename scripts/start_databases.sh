#!/usr/bin/env bash
# Start N PostgreSQL and/or N Oracle XE containers on consecutive ports.
#
# One container is the bottleneck for generation and evaluation alike: a PostgreSQL
# observation is a transaction against a single server, and an Oracle observation rebuilds
# a schema from its dump.  Oracle XE makes it worse -- Express Edition is licensed to two
# CPUs, so a single instance cannot be scaled by adding workers.  Running several identical
# instances and giving each worker thread one of them is the way out.
#
#   scripts/start_databases.sh postgres 3      # 5532, 5533, 5534
#   scripts/start_databases.sh oracle 2        # 1621, 1622
#   scripts/start_databases.sh status
#   scripts/start_databases.sh stop            # stop, never remove containers
#
# Existing containers are discovered by published port and left alone, regardless of
# name. Missing instances are named procarena-pg-<port> / procarena-ora-<port>.
#
# Starting a container does NOT load the data -- see scripts/load_databases.sh.
# Then point the builders and the evaluator at all of them:
#
#   PROCARENA_PG_PORTS=5532-5534
#   PROCARENA_ORACLE_PORTS=1621-1622

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="$ROOT/.env"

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

PG_IMAGE="postgres:12"
ORA_IMAGE="gvenzl/oracle-xe:21-slim"
ORA_PLATFORM="${PROCARENA_ORACLE_PLATFORM:-linux/amd64}"
PG_BASE_PORT="${PROCARENA_PG_PORT:-$(env_value PROCARENA_PG_PORT)}"
ORA_BASE_PORT="${PROCARENA_ORACLE_PORT:-$(env_value PROCARENA_ORACLE_PORT)}"
PG_BASE_PORT="${PG_BASE_PORT:-5532}"
ORA_BASE_PORT="${ORA_BASE_PORT:-1621}"
PG_USER="${PROCARENA_PG_USER:-$(env_value PROCARENA_PG_USER)}"; PG_USER="${PG_USER:-postgres}"
PG_PASSWORD="${PROCARENA_PG_PASSWORD:-$(env_value PROCARENA_PG_PASSWORD)}"
ORA_PASSWORD="${PROCARENA_ORACLE_PASSWORD:-$(env_value PROCARENA_ORACLE_PASSWORD)}"

container_for_port() {
  local port="$1"
  docker ps --format '{{.Names}} {{.Ports}}' | awk -v p=":$port->" 'index($0,p){print $1; exit}'
}

usage() { sed -n '2,24p' "$0" | sed 's/^# \{0,1\}//'; exit 1; }

start_postgres() {
  local count="$1" port name existing i
  [ -n "$PG_PASSWORD" ] || { echo "PROCARENA_PG_PASSWORD is missing from .env" >&2; exit 2; }
  for ((i = 0; i < count; i++)); do
    port=$((PG_BASE_PORT + i))
    existing="$(container_for_port "$port")"
    if [ -n "$existing" ]; then
      echo "postgres :$port  -> existing $existing, left alone"
      continue
    fi
    name="procarena-pg-$port"
    if docker ps -a --format '{{.Names}}' | grep -qx "$name"; then
      docker start "$name" >/dev/null && echo "postgres :$port  -> started $name (existing)"
    else
      docker run -d --name "$name" \
        -e POSTGRES_USER="$PG_USER" \
        -e POSTGRES_PASSWORD="$PG_PASSWORD" \
        -e POSTGRES_DB=postgres \
        -p "$port:5432" "$PG_IMAGE" >/dev/null
      echo "postgres :$port  -> created $name"
    fi
  done
  echo
  echo "PROCARENA_PG_PORTS=$PG_BASE_PORT-$((PG_BASE_PORT + count - 1))"
}

start_oracle() {
  local count="$1" port name existing i
  [ -n "$ORA_PASSWORD" ] || { echo "PROCARENA_ORACLE_PASSWORD is missing from .env" >&2; exit 2; }
  for ((i = 0; i < count; i++)); do
    port=$((ORA_BASE_PORT + i))
    existing="$(container_for_port "$port")"
    if [ -n "$existing" ]; then
      echo "oracle   :$port  -> existing $existing, left alone"
      continue
    fi
    name="procarena-ora-$port"
    if docker ps -a --format '{{.Names}}' | grep -qx "$name"; then
      docker start "$name" >/dev/null && echo "oracle   :$port  -> started $name (existing)"
    else
      # XEPDB1 is the service name the code connects to; keep it identical everywhere.
      docker run -d --platform "$ORA_PLATFORM" --name "$name" \
        -e ORACLE_PASSWORD="$ORA_PASSWORD" \
        -p "$port:1521" "$ORA_IMAGE" >/dev/null
      echo "oracle   :$port  -> created $name (first boot takes a few minutes)"
    fi
  done
  echo
  echo "PROCARENA_ORACLE_PORTS=$ORA_BASE_PORT-$((ORA_BASE_PORT + count - 1))"
}

status() {
  docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'
}

stop() {
  local names
  names=$(docker ps --format '{{.Names}}' | grep -E '^procarena-(pg|ora)-' || true)
  if [ -z "$names" ]; then
    echo "no running port-named ProcArena containers"
    return
  fi
  echo "$names" | xargs docker stop >/dev/null
  echo "stopped (containers and their data were kept):"
  echo "$names" | sed 's/^/  /'
}

case "${1:-}" in
  postgres) start_postgres "${2:?how many instances?}" ;;
  oracle)   start_oracle "${2:?how many instances?}" ;;
  status)   status ;;
  stop)     stop ;;
  *)        usage ;;
esac
