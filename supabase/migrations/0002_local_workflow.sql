DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'draftly_board') THEN
    CREATE ROLE draftly_board NOLOGIN NOBYPASSRLS;
  END IF;
END $$;

CREATE SCHEMA IF NOT EXISTS draftly_private;
REVOKE ALL ON SCHEMA draftly_private FROM PUBLIC;
CREATE TABLE IF NOT EXISTS draftly_private.workspace_logins (
  login_role name PRIMARY KEY,
  workspace_id uuid NOT NULL REFERENCES public.workspaces(id)
);

CREATE OR REPLACE FUNCTION public.draftly_workspace()
RETURNS uuid
LANGUAGE sql STABLE SECURITY DEFINER
SET search_path = pg_catalog
AS $$
  SELECT workspace_id FROM draftly_private.workspace_logins WHERE login_role = session_user
$$;
REVOKE ALL ON FUNCTION public.draftly_workspace() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.draftly_workspace() TO draftly_agent, draftly_board;

CREATE TABLE IF NOT EXISTS workspace_profiles (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  workspace_id uuid NOT NULL REFERENCES workspaces(id),
  site_url text NOT NULL CHECK (site_url ~ '^https?://'),
  profile jsonb NOT NULL CHECK (jsonb_typeof(profile) = 'object' AND profile <> '{}'::jsonb),
  fetched_at timestamptz NOT NULL DEFAULT clock_timestamp()
);
CREATE INDEX IF NOT EXISTS workspace_profiles_latest ON workspace_profiles (workspace_id, id DESC);

CREATE TABLE IF NOT EXISTS seo_plan_versions (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  workspace_id uuid NOT NULL REFERENCES workspaces(id),
  origin_piece_id uuid REFERENCES pieces(id),
  completed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
  UNIQUE NULLS NOT DISTINCT (workspace_id, origin_piece_id)
);
CREATE INDEX IF NOT EXISTS seo_plan_versions_latest ON seo_plan_versions (workspace_id, completed_at DESC, id DESC);

-- Only complete legacy groups are eligible. The live writer seals new groups atomically.
INSERT INTO seo_plan_versions (workspace_id, origin_piece_id, completed_at)
SELECT cp.workspace_id, cp.origin_piece_id, max(cp.created_at)
FROM content_plan cp
WHERE EXISTS (
  SELECT FROM keywords_raw k WHERE k.workspace_id = cp.workspace_id
    AND k.origin_piece_id IS NOT DISTINCT FROM cp.origin_piece_id
) AND EXISTS (
  SELECT FROM topic_clusters c WHERE c.workspace_id = cp.workspace_id
    AND c.origin_piece_id IS NOT DISTINCT FROM cp.origin_piece_id
)
GROUP BY cp.workspace_id, cp.origin_piece_id
ON CONFLICT DO NOTHING;

CREATE OR REPLACE VIEW active_seo_plans WITH (security_invoker = true) AS
SELECT DISTINCT ON (workspace_id) workspace_id, id, origin_piece_id, completed_at
FROM seo_plan_versions
ORDER BY workspace_id, completed_at DESC, id DESC;

CREATE TABLE IF NOT EXISTS draft_versions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workspace_id uuid NOT NULL REFERENCES workspaces(id),
  piece_id uuid NOT NULL REFERENCES pieces(id),
  source_document_id uuid NOT NULL UNIQUE REFERENCES source_documents(id),
  adaptation_ids uuid[] NOT NULL,
  ready boolean NOT NULL,
  created_at timestamptz NOT NULL DEFAULT clock_timestamp()
);
CREATE INDEX IF NOT EXISTS draft_versions_piece ON draft_versions (piece_id, created_at DESC, id DESC);

ALTER TABLE pieces ADD COLUMN IF NOT EXISTS current_version_id uuid REFERENCES draft_versions(id);
ALTER TABLE pieces DROP CONSTRAINT IF EXISTS pieces_status_check;
ALTER TABLE pieces ADD CONSTRAINT pieces_status_check CHECK (
  status IN ('draft', 'needs_revision', 'awaiting_approval', 'approved', 'handed_back', 'remote_draft', 'published')
);
ALTER TABLE approvals ADD COLUMN IF NOT EXISTS draft_version_id uuid REFERENCES draft_versions(id);
CREATE UNIQUE INDEX IF NOT EXISTS approvals_one_per_version ON approvals (draft_version_id)
WHERE draft_version_id IS NOT NULL;
ALTER TABLE calendar_slots ADD COLUMN IF NOT EXISTS content_plan_id uuid REFERENCES content_plan(id);

-- The scope is bound to the provisioned PostgreSQL login. A caller cannot set it in SQL.
DO $$
DECLARE
  target record;
BEGIN
  FOR target IN
    SELECT name AS table_name, CASE WHEN name = 'workspaces' THEN 'id' ELSE 'workspace_id' END AS scope_column
    FROM unnest(ARRAY['workspaces','workspace_profiles','pieces','source_documents','adaptations',
      'keywords_raw','topic_clusters','content_plan','seo_plan_versions','calendar_slots','approvals',
      'agent_events','draft_versions']) AS name
  LOOP
    EXECUTE format('ALTER TABLE public.%I ENABLE ROW LEVEL SECURITY', target.table_name);
    EXECUTE format('DROP POLICY IF EXISTS %I ON public.%I', target.table_name || '_owner', target.table_name);
    EXECUTE format('DROP POLICY IF EXISTS %I ON public.%I', target.table_name || '_agent', target.table_name);
    EXECUTE format('DROP POLICY IF EXISTS %I ON public.%I', target.table_name || '_agent_scope', target.table_name);
    EXECUTE format('DROP POLICY IF EXISTS draftly_bound_workspace ON public.%I', target.table_name);
    EXECUTE format(
      'CREATE POLICY draftly_bound_workspace ON public.%I TO draftly_agent, draftly_board USING (%I = (SELECT public.draftly_workspace())) WITH CHECK (%I = (SELECT public.draftly_workspace()))',
      target.table_name, target.scope_column, target.scope_column
    );
    EXECUTE format('GRANT SELECT ON public.%I TO draftly_agent, draftly_board', target.table_name);
  END LOOP;
END $$;

REVOKE INSERT ON pieces, source_documents, adaptations, keywords_raw, topic_clusters, content_plan,
  calendar_slots, approvals, agent_events FROM draftly_agent;
REVOKE UPDATE (status, published_url, published_at) ON pieces FROM draftly_agent;
GRANT INSERT (id, workspace_id, lane, platform, content_type, topic) ON pieces TO draftly_agent;
GRANT INSERT (workspace_id, site_url, profile) ON workspace_profiles TO draftly_agent;
GRANT INSERT (id, workspace_id, piece_id, kind, body) ON source_documents TO draftly_agent;
GRANT INSERT (id, workspace_id, source_document_id, platform, body) ON adaptations TO draftly_agent;
GRANT INSERT (id, workspace_id, piece_id, slot_on, platform, content_type, topic, content_plan_id)
  ON calendar_slots TO draftly_agent;
GRANT INSERT (workspace_id, piece_id, event, detail) ON agent_events TO draftly_agent;
GRANT SELECT ON active_seo_plans TO draftly_agent, draftly_board;

-- Related rows in this workspace must also point to parents in this workspace.
DO $$
DECLARE
  link record;
BEGIN
  FOR link IN SELECT * FROM (VALUES
    ('source_documents','piece_id','pieces',false),
    ('adaptations','source_document_id','source_documents',false),
    ('calendar_slots','piece_id','pieces',true),
    ('calendar_slots','content_plan_id','content_plan',true),
    ('agent_events','piece_id','pieces',true)
  ) AS links(child, key_column, parent, optional)
  LOOP
    EXECUTE format('DROP POLICY IF EXISTS %I ON public.%I', 'draftly_parent_' || link.key_column, link.child);
    EXECUTE format(
      'CREATE POLICY %I ON public.%I AS RESTRICTIVE FOR INSERT TO draftly_agent WITH CHECK (%sEXISTS (SELECT FROM public.%I WHERE id = %I.%I))',
      'draftly_parent_' || link.key_column, link.child,
      CASE WHEN link.optional THEN format('%I IS NULL OR ', link.key_column) ELSE '' END,
      link.parent, link.child, link.key_column
    );
  END LOOP;
END $$;

CREATE OR REPLACE FUNCTION public.draftly_reject_seo_rows_for_direct()
RETURNS trigger LANGUAGE plpgsql SET search_path = pg_catalog
AS $$
BEGIN
  IF NEW.origin_piece_id IS NOT NULL AND EXISTS (
    SELECT FROM public.pieces WHERE id = NEW.origin_piece_id AND lane = 'direct'
  ) THEN
    RAISE EXCEPTION 'direct lane cannot store keywords, clusters, or a content plan';
  END IF;
  RETURN NEW;
END $$;

CREATE OR REPLACE FUNCTION public.draftly_save_plan(
  job_topic text, keywords jsonb, clusters jsonb, plan jsonb
) RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER
SET search_path = pg_catalog
AS $$
DECLARE
  scope uuid := public.draftly_workspace();
  job uuid;
BEGIN
  IF scope IS NULL THEN RAISE EXCEPTION 'No workspace bound to this login'; END IF;
  IF coalesce(jsonb_array_length(keywords), 0) = 0
     OR coalesce(jsonb_array_length(clusters), 0) = 0
     OR coalesce(jsonb_array_length(plan), 0) = 0 THEN
    RAISE EXCEPTION 'A complete plan requires keywords, clusters and plan rows';
  END IF;

  -- Serialize completed plan versions for this workspace.
  PERFORM 1 FROM public.workspaces WHERE id = scope FOR UPDATE;
  INSERT INTO public.pieces (workspace_id, lane, platform, content_type, topic)
  VALUES (scope, 'seo', 'website', 'plan', job_topic) RETURNING id INTO job;

  INSERT INTO public.keywords_raw (workspace_id, origin_piece_id, keyword, intent, source)
  SELECT scope, job, keyword, intent, source
  FROM jsonb_to_recordset(keywords) AS item(keyword text, intent text, source text);

  INSERT INTO public.topic_clusters (workspace_id, origin_piece_id, cluster_name, primary_keyword)
  SELECT scope, job, cluster_name, primary_keyword
  FROM jsonb_to_recordset(clusters) AS item(cluster_name text, primary_keyword text);

  INSERT INTO public.content_plan (workspace_id, origin_piece_id, cluster_name, content_type,
    suggested_title, target_keyword, supporting_keywords, estimated_word_count, priority_score, notes)
  SELECT scope, job, item.cluster_name, item.content_type, item.suggested_title, item.target_keyword,
    item.supporting_keywords::text, item.estimated_word_count, item.priority_score, item.notes
  FROM jsonb_to_recordset(plan) AS item(cluster_name text, content_type text, suggested_title text,
    target_keyword text, supporting_keywords jsonb, estimated_word_count integer,
    priority_score numeric, notes text);

  IF EXISTS (
    SELECT FROM public.keywords_raw k WHERE k.origin_piece_id = job AND btrim(k.keyword) = ''
  ) OR EXISTS (
    SELECT FROM public.topic_clusters c WHERE c.origin_piece_id = job
      AND (btrim(c.cluster_name) = '' OR NOT EXISTS (
        SELECT FROM public.keywords_raw k WHERE k.origin_piece_id = job AND k.keyword = c.primary_keyword
      ))
  ) OR EXISTS (
    SELECT FROM public.content_plan p WHERE p.origin_piece_id = job
      AND (nullif(btrim(p.suggested_title), '') IS NULL OR NOT EXISTS (
        SELECT FROM public.topic_clusters c WHERE c.origin_piece_id = job AND c.cluster_name = p.cluster_name
      ) OR NOT EXISTS (
        SELECT FROM public.keywords_raw k WHERE k.origin_piece_id = job AND k.keyword = p.target_keyword
      ))
  ) THEN
    RAISE EXCEPTION 'Plan rows require titles and valid cluster and keyword references' USING ERRCODE = '23514';
  END IF;

  INSERT INTO public.seo_plan_versions (workspace_id, origin_piece_id) VALUES (scope, job);
  RETURN job;
END $$;

CREATE OR REPLACE FUNCTION public.draftly_register_draft(source_id uuid, ready_for_review boolean)
RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER
SET search_path = pg_catalog
AS $$
DECLARE
  scope uuid := public.draftly_workspace();
  job public.pieces%ROWTYPE;
  version_id uuid;
  platform_versions uuid[];
BEGIN
  SELECT p.* INTO job FROM public.pieces p
    JOIN public.source_documents s ON s.piece_id = p.id AND s.workspace_id = p.workspace_id
    WHERE s.id = source_id AND p.workspace_id = scope FOR UPDATE OF p;
  IF NOT FOUND THEN RAISE EXCEPTION 'Draft source not found in this workspace'; END IF;
  IF job.status IN ('approved', 'handed_back', 'remote_draft', 'published') THEN
    RAISE EXCEPTION 'Revisions of confirmed drafts require a new piece';
  END IF;

  SELECT coalesce(array_agg(id ORDER BY platform, id), ARRAY[]::uuid[]) INTO platform_versions
    FROM public.adaptations WHERE source_document_id = source_id AND workspace_id = scope;
  IF job.lane = 'social' AND cardinality(platform_versions) = 0 THEN
    RAISE EXCEPTION 'A social draft requires adaptations';
  END IF;

  INSERT INTO public.draft_versions (workspace_id, piece_id, source_document_id, adaptation_ids, ready)
    VALUES (scope, job.id, source_id, platform_versions, ready_for_review) RETURNING id INTO version_id;
  UPDATE public.pieces SET current_version_id = version_id,
    status = CASE WHEN ready_for_review THEN 'awaiting_approval' ELSE 'needs_revision' END
    WHERE id = job.id;
  RETURN version_id;
END $$;

CREATE OR REPLACE FUNCTION public.draftly_approve(version_id uuid, owner_phrase text)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER
SET search_path = pg_catalog
AS $$
DECLARE
  job public.pieces%ROWTYPE;
BEGIN
  SELECT * INTO job FROM public.pieces
    WHERE current_version_id = version_id AND workspace_id = public.draftly_workspace() FOR UPDATE;
  IF NOT FOUND OR job.status <> 'awaiting_approval' OR nullif(btrim(owner_phrase), '') IS NULL THEN
    RAISE EXCEPTION 'Current reviewable draft and explicit approval are required';
  END IF;
  INSERT INTO public.approvals (workspace_id, piece_id, phrase, draft_version_id)
    VALUES (job.workspace_id, job.id, owner_phrase, version_id);
  UPDATE public.pieces SET status = 'approved' WHERE id = job.id;
END $$;

CREATE OR REPLACE FUNCTION public.draftly_hand_back(version_id uuid)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER
SET search_path = pg_catalog
AS $$
BEGIN
  UPDATE public.pieces SET status = 'handed_back'
    WHERE current_version_id = version_id AND workspace_id = public.draftly_workspace()
      AND status = 'approved'
      AND EXISTS (SELECT FROM public.approvals a WHERE a.draft_version_id = version_id);
  IF NOT FOUND THEN RAISE EXCEPTION 'Current approved draft required for handback'; END IF;
END $$;

CREATE OR REPLACE FUNCTION public.draftly_link_slot(slot_id uuid, job_id uuid)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER
SET search_path = pg_catalog
AS $$
BEGIN
  UPDATE public.calendar_slots c SET piece_id = job_id
  WHERE c.id = slot_id AND c.workspace_id = public.draftly_workspace()
    AND (c.piece_id IS NULL OR c.piece_id = job_id)
    AND EXISTS (SELECT FROM public.pieces p WHERE p.id = job_id AND p.workspace_id = c.workspace_id);
  IF NOT FOUND THEN RAISE EXCEPTION 'Unlinked slot and piece in the same workspace required'; END IF;
END $$;

REVOKE ALL ON FUNCTION public.draftly_save_plan(text, jsonb, jsonb, jsonb),
  public.draftly_register_draft(uuid, boolean), public.draftly_approve(uuid, text),
  public.draftly_hand_back(uuid), public.draftly_link_slot(uuid, uuid) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.draftly_save_plan(text, jsonb, jsonb, jsonb),
  public.draftly_register_draft(uuid, boolean), public.draftly_approve(uuid, text),
  public.draftly_hand_back(uuid), public.draftly_link_slot(uuid, uuid) TO draftly_agent;
