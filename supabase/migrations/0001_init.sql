-- Draftly v1. Customer-owned Postgres. Adapted from the PGP content tables.
-- The agent role inserts new rows and may update piece status only.

CREATE EXTENSION IF NOT EXISTS pgcrypto;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'draftly_agent') THEN
    CREATE ROLE draftly_agent NOINHERIT NOBYPASSRLS;
  END IF;
END
$$;

CREATE TABLE IF NOT EXISTS workspaces (
  id                  uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_id            uuid NOT NULL,
  name                text NOT NULL,
  site_url            text,
  topic               text,
  voice               jsonb NOT NULL DEFAULT '{}'::jsonb,
  audience            jsonb NOT NULL DEFAULT '{}'::jsonb,
  profile             jsonb NOT NULL DEFAULT '{}'::jsonb,
  profile_fetched_at  timestamptz,
  created_at          timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS pieces (
  id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id    uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  lane            text NOT NULL CHECK (lane IN ('direct', 'seo', 'social')),
  platform        text,
  content_type    text,
  topic           text,
  status          text NOT NULL DEFAULT 'draft' CHECK (
    status IN (
      'draft',
      'needs_revision',
      'awaiting_approval',
      'approved',
      'handed_back',
      'published'
    )
  ),
  published_url   text,
  published_at    timestamptz,
  created_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS pieces_workspace_idx ON pieces (workspace_id, created_at DESC);

CREATE TABLE IF NOT EXISTS source_documents (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id  uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  piece_id      uuid NOT NULL REFERENCES pieces(id) ON DELETE CASCADE,
  kind          text NOT NULL CHECK (kind IN ('brief', 'article', 'email', 'letter', 'proposal')),
  body          text NOT NULL,
  created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS source_documents_piece_idx ON source_documents (piece_id);

CREATE TABLE IF NOT EXISTS adaptations (
  id                   uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id         uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  source_document_id   uuid NOT NULL REFERENCES source_documents(id) ON DELETE CASCADE,
  platform             text NOT NULL,
  body                 text NOT NULL,
  created_at           timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS adaptations_source_idx ON adaptations (source_document_id);

CREATE TABLE IF NOT EXISTS keywords_raw (
  id                 uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id       uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  origin_piece_id    uuid REFERENCES pieces(id) ON DELETE CASCADE,
  keyword            text NOT NULL,
  search_volume      numeric,
  volume_is_measured boolean NOT NULL DEFAULT false,
  intent             text,
  source             text,
  created_at         timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS topic_clusters (
  id                uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id      uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  origin_piece_id   uuid REFERENCES pieces(id) ON DELETE CASCADE,
  cluster_name      text NOT NULL,
  primary_keyword   text,
  created_at        timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS content_plan (
  id                    uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id          uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  origin_piece_id       uuid REFERENCES pieces(id) ON DELETE CASCADE,
  cluster_name          text,
  content_type          text,
  suggested_title       text,
  target_keyword        text,
  supporting_keywords   text,
  search_volume         numeric,
  volume_is_measured    boolean NOT NULL DEFAULT false,
  estimated_word_count  integer,
  priority_score        numeric,
  status                text NOT NULL DEFAULT 'pending',
  notes                 text,
  created_at            timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS calendar_slots (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id   uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  piece_id       uuid REFERENCES pieces(id) ON DELETE SET NULL,
  slot_on        date NOT NULL,
  platform       text,
  content_type   text,
  topic          text NOT NULL,
  created_at     timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS approvals (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  piece_id     uuid NOT NULL REFERENCES pieces(id) ON DELETE CASCADE,
  phrase       text NOT NULL,
  created_at   timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS agent_events (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id  uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  piece_id      uuid REFERENCES pieces(id) ON DELETE SET NULL,
  event         text NOT NULL,
  detail        jsonb NOT NULL DEFAULT '{}'::jsonb,
  created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE OR REPLACE FUNCTION draftly_reject_seo_rows_for_direct()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  IF NEW.origin_piece_id IS NOT NULL AND EXISTS (
    SELECT 1 FROM pieces WHERE id = NEW.origin_piece_id AND lane = 'direct'
  ) THEN
    RAISE EXCEPTION 'direct lane cannot store keywords, clusters, or a content plan';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS keywords_raw_no_direct ON keywords_raw;
CREATE TRIGGER keywords_raw_no_direct
  BEFORE INSERT OR UPDATE ON keywords_raw
  FOR EACH ROW EXECUTE FUNCTION draftly_reject_seo_rows_for_direct();

DROP TRIGGER IF EXISTS topic_clusters_no_direct ON topic_clusters;
CREATE TRIGGER topic_clusters_no_direct
  BEFORE INSERT OR UPDATE ON topic_clusters
  FOR EACH ROW EXECUTE FUNCTION draftly_reject_seo_rows_for_direct();

DROP TRIGGER IF EXISTS content_plan_no_direct ON content_plan;
CREATE TRIGGER content_plan_no_direct
  BEFORE INSERT OR UPDATE ON content_plan
  FOR EACH ROW EXECUTE FUNCTION draftly_reject_seo_rows_for_direct();

ALTER TABLE workspaces ENABLE ROW LEVEL SECURITY;
ALTER TABLE pieces ENABLE ROW LEVEL SECURITY;
ALTER TABLE source_documents ENABLE ROW LEVEL SECURITY;
ALTER TABLE adaptations ENABLE ROW LEVEL SECURITY;
ALTER TABLE keywords_raw ENABLE ROW LEVEL SECURITY;
ALTER TABLE topic_clusters ENABLE ROW LEVEL SECURITY;
ALTER TABLE content_plan ENABLE ROW LEVEL SECURITY;
ALTER TABLE calendar_slots ENABLE ROW LEVEL SECURITY;
ALTER TABLE approvals ENABLE ROW LEVEL SECURITY;
ALTER TABLE agent_events ENABLE ROW LEVEL SECURITY;

-- Session scope. The host sets these at the start of a job.
-- app.owner_id: the signed-in owner (dashboard / SQL owner role).
-- app.workspace_id: the only workspace this agent session may touch.

CREATE OR REPLACE FUNCTION draftly_owner_match(owner uuid)
RETURNS boolean
LANGUAGE sql
STABLE
AS $$
  SELECT owner::text = current_setting('app.owner_id', true);
$$;

CREATE OR REPLACE FUNCTION draftly_workspace_match(workspace uuid)
RETURNS boolean
LANGUAGE sql
STABLE
AS $$
  SELECT workspace::text = current_setting('app.workspace_id', true);
$$;

DROP POLICY IF EXISTS workspaces_owner ON workspaces;
CREATE POLICY workspaces_owner ON workspaces
  USING (draftly_owner_match(owner_id))
  WITH CHECK (draftly_owner_match(owner_id));

DROP POLICY IF EXISTS workspaces_agent ON workspaces;
CREATE POLICY workspaces_agent ON workspaces
  FOR SELECT
  TO draftly_agent
  USING (draftly_workspace_match(id));

DROP POLICY IF EXISTS workspaces_agent_scope ON workspaces;
CREATE POLICY workspaces_agent_scope ON workspaces
  AS RESTRICTIVE
  FOR SELECT
  TO draftly_agent
  USING (draftly_workspace_match(id));

DO $$
DECLARE
  tbl text;
BEGIN
  FOREACH tbl IN ARRAY ARRAY[
    'pieces',
    'source_documents',
    'adaptations',
    'keywords_raw',
    'topic_clusters',
    'content_plan',
    'calendar_slots',
    'approvals',
    'agent_events'
  ]
  LOOP
    EXECUTE format('DROP POLICY IF EXISTS %I_owner ON %I', tbl, tbl);
    EXECUTE format(
      'CREATE POLICY %I_owner ON %I USING (draftly_workspace_match(workspace_id) OR workspace_id IN (SELECT id FROM workspaces WHERE draftly_owner_match(owner_id))) WITH CHECK (draftly_workspace_match(workspace_id) OR workspace_id IN (SELECT id FROM workspaces WHERE draftly_owner_match(owner_id)))',
      tbl, tbl
    );
    EXECUTE format('DROP POLICY IF EXISTS %I_agent ON %I', tbl, tbl);
    EXECUTE format(
      'CREATE POLICY %I_agent ON %I TO draftly_agent USING (draftly_workspace_match(workspace_id)) WITH CHECK (draftly_workspace_match(workspace_id))',
      tbl, tbl
    );
    -- Restrictive: owner policies are public, so without this an agent session
    -- that also sets app.owner_id could write every workspace that owner has.
    EXECUTE format('DROP POLICY IF EXISTS %I_agent_scope ON %I', tbl, tbl);
    EXECUTE format(
      'CREATE POLICY %I_agent_scope ON %I AS RESTRICTIVE TO draftly_agent USING (draftly_workspace_match(workspace_id)) WITH CHECK (draftly_workspace_match(workspace_id))',
      tbl, tbl
    );
  END LOOP;
END
$$;

GRANT SELECT ON workspaces TO draftly_agent;
GRANT SELECT, INSERT ON
  pieces,
  source_documents,
  adaptations,
  keywords_raw,
  topic_clusters,
  content_plan,
  calendar_slots,
  approvals,
  agent_events
TO draftly_agent;

GRANT UPDATE (status, published_url, published_at) ON pieces TO draftly_agent;

REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM draftly_agent;
