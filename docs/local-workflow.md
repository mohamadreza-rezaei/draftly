# Draftly database workflow and local test setup

For running the agent, start with [Supabase setup](supabase.md). The local steps below describe provisioning a test or migration source.

## Provision once

1. Run `make setup` with the local database administrator. Both migrations run in one transaction. Existing workspace profiles remain readable, and complete groups of legacy keyword, cluster and plan rows are recognized.
2. As the database administrator, choose the intended workspace from `SELECT id, name FROM public.workspaces;`. Create two separate logins in that database's PostgreSQL cluster. Use unique names if you provision another workspace and replace the example ID with the intended workspace.

   ```sql
   CREATE ROLE draftly_writer_local LOGIN INHERIT IN ROLE draftly_agent;
   CREATE ROLE draftly_board_local LOGIN INHERIT IN ROLE draftly_board;
   INSERT INTO draftly_private.workspace_logins (login_role, workspace_id) VALUES
     ('draftly_writer_local', '00000000-0000-4000-8000-000000000001'),
     ('draftly_board_local', '00000000-0000-4000-8000-000000000001');
   ```

   Use psql's `\password draftly_writer_local` and `\password draftly_board_local` to set different passwords. For psql, put the password in `~/.pgpass` (mode `0600`) or the host password store, and keep it out of the writer URL. Supply the board connection through its server environment. Keep administrator credentials for setup.
3. Use psql with the restricted writer to exercise the local SQL fixtures. The agent entry point requires Supabase. Set `DRAFTLY_DATABASE_URL` for the board reader in the other repo when testing against PostgreSQL. The dev board starts with `npm run dev:board` on loopback. A production board with a database requires `DRAFTLY_BOARD_PASSWORD` (a random secret of at least 24 characters) and HTTPS. Its username is `owner`.

## Upgrade existing drafts

An older piece awaiting approval may have no draft version. Verify which stored source and adaptations the owner should see, register that source with `draftly_register_draft`, and show the exact snapshot and new version ID before taking approval. Existing confirmations remain in the legacy approval log. If an earlier delivery record has no version ID, the board labels its stored status as a legacy delivery. Older writers sometimes used `published` for a remote draft.

## Workspace and writes

- In every new chat, identify the workspace with `SELECT id, name, topic, voice, audience FROM workspaces WHERE id = draftly_workspace();`. The bound PostgreSQL login enforces the scope, regardless of optional session settings.
- For a draft, start a transaction. Insert the piece and capture its ID with `RETURNING id`, then insert the source text and any adaptations with the IDs returned by the prior statements. Call `draftly_register_draft(source_id, ready_for_review)` and commit. Use psql's `\gset` after a one-row query and `:'variable'` for safe SQL literals. When building SQL from user text, bind the value through your client or psql variables. Never interpolate unescaped user text as SQL.
- For a plan, `draftly_save_plan(topic, keywords, clusters, plan)` takes three JSON arrays. It creates the plan piece and returns its ID after recording the complete plan version. Reuse plans through `active_seo_plans` and read each table by the matching workspace and origin ID. The writer only inserts profile revisions into `workspace_profiles`. Use `ORDER BY id DESC LIMIT 1` for the latest profile.
- For review, read the source and adaptation IDs captured in the registered `draft_versions` row. Show exactly those texts and the version ID. After explicit owner approval, call `draftly_approve(version_id, exact_phrase)` and hand the text back with `draftly_hand_back(version_id)`. A revised text gets a new source and version. The database verifies the target version. The host is responsible for authenticating the owner's chat message.
- For a confirmed calendar slot, use `draftly_link_slot(slot_id, piece_id)` once the piece is saved. Record stage timing, measured host call counts when available, and any quality pass or issues in `agent_events.detail`.

`make check` verifies grants and workflow against PostgreSQL using an administrator. The test scripts roll back their fixture writes.
