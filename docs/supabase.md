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

When a site must appear in the Draftly board, provision both its content writer and its separate board reader. Add the reader to the UI server's `DRAFTLY_WORKSPACES` registry and deploy the board update. Verify switching to the site and opening its saved profile, SEO plan and current draft before reporting UI onboarding complete. See `/var/www/draftly-ui/docs/workspaces.md` for the registry format. Never replace another site's reader binding to switch sites.

1. Apply the migrations in order to the owner's Supabase project. For a transfer from local PostgreSQL, take a consistent snapshot of the Draftly tables and import the rows with original IDs in parent-first order. Use an administrator for setup only. Compare the source and destination row counts and checksums before switching the clients. The original PostgreSQL remains the source snapshot until verification.
2. Provision separate logins inheriting `draftly_agent` and `draftly_board`. Bind each login to the intended workspace in `draftly_private.workspace_logins`. Use the session pooler on port 5432 when the local client needs IPv4. Copy its hostname from the project's Connect panel. For custom roles, the pooler username has the form `ROLE.PROJECT_REF`.
3. Configure the host's protected environment or gitignored `.env.agent` with `DRAFTLY_SUPABASE_PROJECT_REF`, `DRAFTLY_AGENT_DB_URL` and the scoped writer password using `PGPASSWORD` or the local PostgreSQL password file. Keep the password out of the URL. Set `PGSSLROOTCERT` to the official CA from the Supabase database settings. If psql is available only in the local container, set `DRAFTLY_PSQL_CONTAINER=postgres`. Run the check, then use `./scripts/agent.sh` for SQL. [Workflow and legacy rows](local-workflow.md)
4. Set `DRAFTLY_DATABASE_URL` in the board's server environment to the separate Supabase reader URL. Use `sslmode=verify-full` and the official CA via `sslrootcert`. Start the personal UI with `npm run dev:board` from the UI repo and open `http://127.0.0.1:3018/fa`. Production also requires the board owner credential and HTTPS.

The Supabase MCP connector supports project inspection and schema administration with the owner's authorization. An agent's content writes use the restricted workspace login. The reader is read-only. Server credentials belong in the host or server environment.

## First-run onboarding and schema upgrades

1. Confirm the owner-designated Supabase project reference. Inspect its migration history and Draftly tables using the official Supabase MCP or CLI. Report the exact project, required schema changes, and intended workspace before asking for approval to initialize or upgrade an incomplete project.
2. On a fresh project, apply the repository migrations in `supabase/migrations/` in order. On the existing production project, the recorded `draftly_workflow_schema` migration represents `0001_init.sql` and `0002_local_workflow.sql`. Verify those schema objects and apply only pending files. `0003_adaptation_content_format.sql` adds an optional format to existing and new adaptations. For a partially initialized project with unclear history, stop and report the mismatch before changing it.
3. Reuse the owner's workspace if present. For a new workspace, obtain the owner's UUID, generate a workspace UUID, and run the bootstrap below with an administrator. A rerun for the same owner, workspace and writer preserves stored data and credentials. Use the administrator only for setup.

   ```bash
   psql --no-psqlrc --single-transaction --set=ON_ERROR_STOP=1 \
     --set=owner_id="$DRAFTLY_OWNER_ID" --set=workspace_id="$DRAFTLY_WORKSPACE_ID" \
     --set=workspace_name="$DRAFTLY_WORKSPACE_NAME" --set=writer_login="$DRAFTLY_WRITER_LOGIN" \
     --file=supabase/bootstrap_workspace.sql "$DRAFTLY_ADMIN_URL"
   ```

   Use verified TLS and an administrator URL without a password in the arguments. Give a newly created login a password in an administrative psql session with `\password ROLE_NAME` and store it securely. For an existing workspace, using the existing bound writer requires no new workspace or password. A second host may use its own new writer login with the same workspace ID and owner ID.
4. Switch out of the administrator context and run `./scripts/agent.sh --check` with the writer. Verify that only the intended workspace is visible before a content run. If it fails, stop and report which dependency, credential, schema object, or workspace scope needs attention.

## Hosted Grok Bot

- Give the Bot's hosted computer a private checkout with Bash, Python 3, and `psql`. Place the official Supabase CA certificate there. Set `PGSSLROOTCERT` to that file and configure the project ref plus the password-free writer URL from the Supabase Connect panel. Use a session pooler on port 5432 where IPv4 is needed.
- Supply the writer password through protected runtime secret injection such as `PGPASSWORD`, provided the host makes that secret available to the actual shell process. Keep the value out of chat, Git, and command arguments. Run `./scripts/agent.sh --check` on the hosted computer itself.
- An official Supabase MCP session can inspect and initialize the project with the owner's approval. Project scoping in that connector does not verify Draftly's workspace-bound writer. If the Bot cannot run the shell command or inject the restricted credential safely, report that exact blocker and continue the pilot on Codex or Grok Build.

[Supabase connection documentation](https://supabase.com/docs/guides/database/connecting-to-postgres) · [Grok Bot secure credentials](https://docs.grok.com/grok-bot/vault)
