#!/usr/bin/env bash
# Called by the Makefile targets migrate, seed, setup, check, and test.
# Applies supabase/migrations/*.sql. Tables: workspaces, pieces, source_documents,
# adaptations, keywords_raw, topic_clusters, content_plan, calendar_slots,
# approvals, agent_events. Timestamps are timestamptz. No production rows.
# The user asked: add a makefile and add scripts to migrate database tables
# or another actions needs inside this project.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ -f "${ROOT}/.env" ]]; then
  set -a
  # shellcheck disable=SC1091
  source "${ROOT}/.env"
  set +a
fi
MIGRATIONS="${ROOT}/supabase/migrations"
SEED="${ROOT}/supabase/seed.sql"
CHECK="${ROOT}/supabase/tests/check_grants.sql"
WORKFLOW_CHECK="${ROOT}/supabase/tests/check_workflow.sql"
CONTAINER="${DRAFTLY_PG_CONTAINER:-postgres}"
DB_NAME="${DRAFTLY_DB:-draftly}"
TEST_DB="${DRAFTLY_TEST_DB:-draftly_test}"

die() {
  printf 'db: %s\n' "$1" >&2
  exit 1
}

require_name() {
  local name="$1"
  [[ "$name" =~ ^[a-zA-Z_][a-zA-Z0-9_]*$ ]] || die "refusing database name: ${name}"
}

pg_user() {
  docker inspect "$CONTAINER" --format '{{range .Config.Env}}{{println .}}{{end}}' \
    | awk -F= '/^POSTGRES_USER=/{print $2; exit}'
}

run_sql() {
  local db="$1"
  if [[ -n "${DRAFTLY_DB_URL:-}" ]]; then
    psql "$DRAFTLY_DB_URL" -v ON_ERROR_STOP=1
    return
  fi
  local user
  user="$(pg_user)"
  [[ -n "$user" ]] || die "POSTGRES_USER is not set on container ${CONTAINER}"
  docker exec -i "$CONTAINER" psql -U "$user" -d "$db" -v ON_ERROR_STOP=1
}

run_file() {
  local db="$1"
  local file="$2"
  [[ -f "$file" ]] || die "missing ${file}"
  printf 'Applying %s\n' "${file#"${ROOT}/"}"
  run_sql "$db" < "$file"
}

ensure_database() {
  local name="$1"
  require_name "$name"
  if [[ -n "${DRAFTLY_DB_URL:-}" ]]; then
    return
  fi
  local user
  user="$(pg_user)"
  [[ -n "$user" ]] || die "POSTGRES_USER is not set on container ${CONTAINER}"
  docker exec -i "$CONTAINER" psql -U "$user" -d postgres -v ON_ERROR_STOP=1 <<SQL
SELECT format('CREATE DATABASE %I', '${name}')
WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = '${name}')\\gexec
SQL
}

apply_migrations() {
  local db="$1"
  local files
  shopt -s nullglob
  files=("${MIGRATIONS}"/*.sql)
  shopt -u nullglob
  [[ "${#files[@]}" -gt 0 ]] || die "no migrations in ${MIGRATIONS}"
  {
    printf 'BEGIN;\n'
    cat "${files[@]}"
    printf '\nCOMMIT;\n'
  } | run_sql "$db"
}

cmd_migrate() {
  ensure_database "$DB_NAME"
  apply_migrations "$DB_NAME"
  printf 'Migrated %s\n' "$DB_NAME"
}

cmd_seed() {
  ensure_database "$DB_NAME"
  run_file "$DB_NAME" "$SEED"
  printf 'Seeded %s\n' "$DB_NAME"
}

cmd_check() {
  run_file "$DB_NAME" "$CHECK"
  run_file "$DB_NAME" "$WORKFLOW_CHECK"
  printf 'Grant check passed on %s\n' "$DB_NAME"
}

cmd_test() (
  if [[ -n "${DRAFTLY_DB_URL:-}" ]]; then
    die "db test uses a throwaway database. Unset DRAFTLY_DB_URL and use the Docker container."
  fi
  local test_db="${TEST_DB}_${BASHPID}_${RANDOM}"
  require_name "$test_db"
  [[ "${#test_db}" -le 63 ]] || die 'test database prefix is too long'
  local user
  user="$(pg_user)"
  [[ -n "$user" ]] || die "POSTGRES_USER is not set on container ${CONTAINER}"
  test_admin() {
    docker exec -i "$CONTAINER" psql -U "$user" -d postgres -v ON_ERROR_STOP=1 "$@"
  }
  test_admin -c "CREATE DATABASE ${test_db}"
  trap 'test_admin -c "DROP DATABASE ${test_db}"' EXIT
  apply_migrations "$test_db"
  run_file "$test_db" "$CHECK"
  run_file "$test_db" "$WORKFLOW_CHECK"
  printf 'Grant and workflow checks passed on %s\n' "$test_db"
)

usage() {
  cat <<EOF
Usage: scripts/db.sh <migrate|seed|check|test>

  migrate   Create ${DB_NAME} if needed and apply supabase/migrations
  seed      Insert the empty workspace in supabase/seed.sql
  check     Run supabase/tests/check_grants.sql (rolls back its own rows)
  test      Migrate a throwaway database, run the check, drop the database

Environment:
  DRAFTLY_DB_URL         psql URL. When set, migrate/seed/check use it.
  DRAFTLY_PG_CONTAINER   Docker container (default: postgres)
  DRAFTLY_DB             Database name (default: draftly)
  DRAFTLY_TEST_DB        Throwaway database name prefix (default: draftly_test)
EOF
}

main() {
  local cmd="${1:-}"
  case "$cmd" in
    migrate) cmd_migrate ;;
    seed) cmd_seed ;;
    check) cmd_check ;;
    test) cmd_test ;;
    *) usage; exit 2 ;;
  esac
}

main "$@"
