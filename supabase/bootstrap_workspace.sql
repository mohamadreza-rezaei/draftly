-- Run as the project administrator with psql --single-transaction.
-- Required variables: workspace_id, owner_id, workspace_name, writer_login.
\set ON_ERROR_STOP on
SELECT :'writer_login' ~ '^draftly_[a-z0-9_]{1,48}$'
  AND :'writer_login' NOT IN ('draftly_agent','draftly_board') AS login_valid \gset
\if :login_valid
\else
DO $$ BEGIN RAISE EXCEPTION 'Choose a new draftly_* writer login'; END $$;
\endif

INSERT INTO public.workspaces (id, owner_id, name)
VALUES (:'workspace_id'::uuid, :'owner_id'::uuid, :'workspace_name')
ON CONFLICT (id) DO NOTHING;
SELECT EXISTS (
  SELECT FROM public.workspaces WHERE id = :'workspace_id'::uuid AND owner_id = :'owner_id'::uuid
) AS workspace_matches \gset
\if :workspace_matches
\else
DO $$ BEGIN RAISE EXCEPTION 'Workspace belongs to a different owner'; END $$;
\endif

-- Existing role names are reusable only if they already represent this workspace.
SELECT NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'writer_login')
  OR EXISTS (
    SELECT FROM draftly_private.workspace_logins b
    JOIN pg_roles r ON r.rolname = b.login_role
    WHERE b.login_role = :'writer_login' AND b.workspace_id = :'workspace_id'::uuid
      AND r.rolcanlogin AND NOT r.rolsuper AND NOT r.rolbypassrls AND NOT r.rolcreaterole AND NOT r.rolcreatedb
      AND pg_has_role(r.oid, 'draftly_agent', 'MEMBER')
      AND NOT pg_has_role(r.oid, 'draftly_board', 'MEMBER')
  ) AS login_matches \gset
\if :login_matches
\else
DO $$ BEGIN RAISE EXCEPTION 'Writer name already exists with a different binding or role'; END $$;
\endif

SELECT format('CREATE ROLE %I LOGIN INHERIT NOBYPASSRLS IN ROLE draftly_agent', :'writer_login')
WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'writer_login') \gexec

INSERT INTO draftly_private.workspace_logins (login_role, workspace_id)
VALUES (:'writer_login', :'workspace_id'::uuid)
ON CONFLICT (login_role) DO NOTHING;

-- Fail the transaction if a concurrent setup claimed the name.
SELECT EXISTS (
  SELECT FROM draftly_private.workspace_logins
  WHERE login_role = :'writer_login' AND workspace_id = :'workspace_id'::uuid
) AS binding_matches \gset
\if :binding_matches
\else
DO $$ BEGIN RAISE EXCEPTION 'Writer login is bound to another workspace'; END $$;
\endif
