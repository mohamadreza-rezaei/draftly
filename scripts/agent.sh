#!/usr/bin/env bash
# Check Supabase before accepting SQL for a workspace.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
config="${DRAFTLY_AGENT_ENV:-$root/.env.agent}"
if [[ -f "$config" ]]; then
  set -a
  # shellcheck source=/dev/null
  source "$config"
  set +a
fi

if [[ $# -gt 1 || ( $# -eq 1 && "$1" != --check ) ]]; then
  printf 'Usage: %s [--check]\n' "$0" >&2
  exit 2
fi
: "${DRAFTLY_SUPABASE_PROJECT_REF:?Connect the intended Supabase project (see docs/supabase.md)}"
: "${DRAFTLY_AGENT_DB_URL:?Configure the scoped Supabase writer URL (see docs/supabase.md)}"
export DRAFTLY_SUPABASE_PROJECT_REF DRAFTLY_AGENT_DB_URL

python3 - <<'PY'
import os
import re
from urllib.parse import parse_qs, urlsplit

project = os.environ.get("DRAFTLY_SUPABASE_PROJECT_REF", "")
url = urlsplit(os.environ.get("DRAFTLY_AGENT_DB_URL", ""))
host = url.hostname or ""
user = url.username or ""
direct = host == f"db.{project}.supabase.co" and "." not in user
pooler = bool(re.fullmatch(r"aws-\d+-[a-z0-9-]+\.pooler\.supabase\.com", host)) and user.endswith(f".{project}")
options = parse_qs(url.query, keep_blank_values=True)
if not (
    re.fullmatch(r"[a-z0-9]{20}", project)
    and url.scheme in ("postgres", "postgresql")
    and url.port == 5432
    and url.path == "/postgres"
    and user and not url.password and (direct or pooler)
    and not options
):
    raise SystemExit("Draftly requires the intended Supabase direct or session-pooler writer URL on port 5432, without a password or query parameters.")
PY

export PGCONNECT_TIMEOUT=8 PGSSLMODE=verify-full
export PGSSLROOTCERT="${PGSSLROOTCERT:-system}"
if command -v psql >/dev/null; then
  client=(psql)
elif [[ -n "${DRAFTLY_PSQL_CONTAINER:-}" ]]; then
  client=(docker exec -i -e PGPASSWORD -e PGCONNECT_TIMEOUT -e PGSSLMODE)
  if [[ "$PGSSLROOTCERT" != system ]]; then
    export DRAFTLY_DB_CA_PEM
    DRAFTLY_DB_CA_PEM="$(cat "$PGSSLROOTCERT")"
    client+=(-e DRAFTLY_DB_CA_PEM "$DRAFTLY_PSQL_CONTAINER" sh -c '
      set -eu
      cert="$(mktemp)"
      trap "rm -f -- $cert" EXIT
      printf "%s\n" "$DRAFTLY_DB_CA_PEM" > "$cert"
      PGSSLROOTCERT="$cert" psql "$@"
    ' draftly-psql)
  else
    client+=(-e PGSSLROOTCERT "$DRAFTLY_PSQL_CONTAINER" psql)
  fi
else
  printf 'Install psql or configure DRAFTLY_PSQL_CONTAINER for the local client.\n' >&2
  exit 1
fi

{
  cat <<'SQL'
SELECT to_regrole('draftly_agent') IS NOT NULL
  AND to_regrole('draftly_board') IS NOT NULL
  AND to_regprocedure('public.draftly_workspace()') IS NOT NULL
  AND to_regclass('public.active_seo_plans') IS NOT NULL
  AND to_regclass('public.draft_versions') IS NOT NULL
  AND EXISTS (
    SELECT FROM pg_catalog.pg_attribute
    WHERE attrelid = to_regclass('public.adaptations') AND attname = 'content_format' AND NOT attisdropped
  ) AS draftly_schema_ready \gset
\if :draftly_schema_ready
\else
DO $$ BEGIN RAISE EXCEPTION 'Draftly schema is missing or outdated. Apply the pending migrations as the project administrator.'; END $$;
\endif

SELECT coalesce(pg_has_role(session_user, 'draftly_agent', 'MEMBER')
  AND NOT pg_has_role(session_user, 'draftly_board', 'MEMBER')
  AND EXISTS (SELECT FROM pg_roles WHERE rolname = session_user AND NOT rolsuper AND NOT rolbypassrls), false)
  AS draftly_writer_role \gset
\if :draftly_writer_role
\else
DO $$ BEGIN RAISE EXCEPTION 'The database login must be the restricted draftly_agent writer.'; END $$;
\endif

SELECT public.draftly_workspace() IS NOT NULL AS draftly_workspace_bound,
  has_column_privilege(session_user, 'public.adaptations', 'content_format', 'INSERT')
    AS draftly_writer_format_grant \gset
\if :draftly_workspace_bound
\else
DO $$ BEGIN RAISE EXCEPTION 'The Draftly writer has no workspace binding.'; END $$;
\endif
\if :draftly_writer_format_grant
\else
DO $$ BEGIN RAISE EXCEPTION 'The writer is missing INSERT permission on adaptations.content_format.'; END $$;
\endif
SQL
  if [[ "${1:-}" == --check ]]; then
    printf '%s\n' "SELECT 'Draftly Supabase connection ready' AS status;"
  else
    cat
  fi
} | "${client[@]}" --no-psqlrc --no-password --set ON_ERROR_STOP=1 --dbname "$DRAFTLY_AGENT_DB_URL" --file=-
