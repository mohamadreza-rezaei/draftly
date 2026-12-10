# Supabase setup and cutover

Draftly requires a migrated Supabase project with one workspace-bound writer login. At the start of every run:

```bash
./scripts/agent.sh --check
```

Continue only when it reports `Draftly Supabase connection ready`. The check validates the URL's project reference, verifies TLS and checks permissions, workspace membership, and required database objects. The SQL entry point runs the same preflight on its own connection. If either check fails, restore the writer connection before any drafting, research, planning, or calendar work.

## Draftly cutover on 2026-12-11

The project's ten source tables were transferred from local `draftly` PostgreSQL to the Supabase project named `draftly`. The source and destination matched for all 158 rows, comparing canonical per-table SHA-256 checksums over the original fields. The newer schema adds version metadata. Existing SEO data resolved to one active plan with 12 rows. The local database remains available as the pre-cutover source.

The local board and workspace writer use individual logins on the verified session pooler in `eu-west-2`. Connection settings are in each repo's ignored environment; the board has its own Next.js build directory to coexist with a server on port 3000.

## Configure a workspace

1. Apply the migrations in order to the owner's Supabase project. For a transfer from local PostgreSQL, take a consistent snapshot of the Draftly tables and import the rows with original IDs in parent-first order. Use an administrator for setup only. Compare the source and destination row counts and checksums before switching the clients. The original PostgreSQL remains the source snapshot until verification.
2. Provision separate logins inheriting `draftly_agent` and `draftly_board`. Bind each login to the intended workspace in `draftly_private.workspace_logins`. Use the session pooler on port 5432 when the local client needs IPv4. Copy its hostname from the project's Connect panel. For custom roles, the pooler username has the form `ROLE.PROJECT_REF`.
3. Configure the host's protected environment or gitignored `.env.agent` with `DRAFTLY_SUPABASE_PROJECT_REF`, `DRAFTLY_AGENT_DB_URL` and the scoped writer password using `PGPASSWORD` or the local PostgreSQL password file. Keep the password out of the URL. Set `PGSSLROOTCERT` to the official CA from the Supabase database settings. If psql is available only in the local container, set `DRAFTLY_PSQL_CONTAINER=postgres`. Run the check, then use `./scripts/agent.sh` for SQL. [Workflow and legacy rows](local-workflow.md)
4. Set `DRAFTLY_DATABASE_URL` in the board's server environment to the separate Supabase reader URL. Use `sslmode=verify-full` and the official CA via `sslrootcert`. Start the personal UI with `npm run dev:board` from the UI repo and open `http://127.0.0.1:3018/fa`. Production also requires the board owner credential and HTTPS.

The Supabase MCP connector supports project inspection and schema administration with the owner's authorization. An agent's content writes use the restricted workspace login. The reader is read-only. Server credentials belong in the host or server environment.
