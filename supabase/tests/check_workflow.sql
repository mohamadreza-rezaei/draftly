\set ON_ERROR_STOP on
BEGIN;
SELECT 'draftly_fixture_agent_' || pg_backend_pid() AS agent_role,
       'draftly_fixture_board_' || pg_backend_pid() AS board_role \gset
CREATE ROLE :"agent_role" INHERIT IN ROLE draftly_agent;
CREATE ROLE :"board_role" INHERIT IN ROLE draftly_board;
INSERT INTO workspaces (id, owner_id, name) VALUES
  ('20000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000010', 'Fixture'),
  ('20000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000010', 'Other');
INSERT INTO draftly_private.workspace_logins VALUES
  (:'agent_role', '20000000-0000-4000-8000-000000000001'),
  (:'board_role', '20000000-0000-4000-8000-000000000001');

SET SESSION AUTHORIZATION :"agent_role";
DO $$
BEGIN
  IF (SELECT count(*) FROM workspaces) <> 1 THEN
    RAISE EXCEPTION 'agent must see exactly its bound workspace';
  END IF;
  IF has_column_privilege(current_user, 'pieces', 'status', 'UPDATE')
     OR has_column_privilege(current_user, 'source_documents', 'body', 'UPDATE')
     OR has_table_privilege(current_user, 'pieces', 'DELETE') THEN
    RAISE EXCEPTION 'writer has an unsafe direct grant';
  END IF;
END $$;
-- A new profile is append-only. A plan write is all-or-nothing and volume stays unknown.
INSERT INTO workspace_profiles (workspace_id, site_url, profile)
VALUES (draftly_workspace(), 'https://example.com', '{"language":"fa"}');
SELECT draftly_save_plan(
  'plan',
  '[{"keyword":"example","search_volume":900}]',
  '[{"cluster_name":"Example","primary_keyword":"example"}]',
  '[{"cluster_name":"Example","suggested_title":"Example","target_keyword":"example","search_volume":900}]'
) AS plan_piece \gset
DO $$
BEGIN
  BEGIN
    PERFORM draftly_save_plan('broken', '[{}]', '[{}]', '[{}]');
    RAISE EXCEPTION 'incomplete plan unexpectedly saved';
  EXCEPTION WHEN not_null_violation THEN NULL;
  END;
  BEGIN
    PERFORM draftly_save_plan(
      'missing plan details', '[{"keyword":"example"}]',
      '[{"cluster_name":"Example","primary_keyword":"example"}]', '[{}]'
    );
    RAISE EXCEPTION 'a plan row without details unexpectedly saved';
  EXCEPTION WHEN check_violation THEN NULL;
  END;
  IF (SELECT count(*) FROM active_seo_plans) <> 1
     OR (SELECT count(*) FROM pieces WHERE topic = 'broken') <> 0
     OR EXISTS (SELECT FROM keywords_raw WHERE search_volume IS NOT NULL OR volume_is_measured)
     OR EXISTS (SELECT FROM content_plan WHERE search_volume IS NOT NULL OR volume_is_measured) THEN
    RAISE EXCEPTION 'invalid plan storage';
  END IF;
END $$;

INSERT INTO pieces (workspace_id, lane, topic)
VALUES (draftly_workspace(), 'direct', 'email') RETURNING id AS email_piece \gset
INSERT INTO source_documents (workspace_id, piece_id, kind, body)
VALUES (draftly_workspace(), :'email_piece', 'email', 'First version') RETURNING id AS first_source \gset
SELECT draftly_register_draft(:'first_source', true) AS first_version \gset
INSERT INTO source_documents (workspace_id, piece_id, kind, body)
VALUES (draftly_workspace(), :'email_piece', 'email', 'Second version') RETURNING id AS second_source \gset
SELECT draftly_register_draft(:'second_source', true) AS second_version \gset

DO $$
DECLARE stale uuid := (SELECT id FROM draft_versions WHERE source_document_id IN
  (SELECT id FROM source_documents WHERE body = 'First version'));
BEGIN
  BEGIN
    PERFORM draftly_approve(stale, 'Approved');
    RAISE EXCEPTION 'stale version was approved';
  EXCEPTION WHEN raise_exception THEN
    IF SQLERRM <> 'Current reviewable draft and explicit approval are required' THEN RAISE; END IF;
  END;
  IF EXISTS (SELECT FROM approvals) THEN RAISE EXCEPTION 'stale approval was saved'; END IF;
END $$;
SELECT draftly_approve(:'second_version', 'I approve the second version');
SELECT draftly_hand_back(:'second_version');

INSERT INTO pieces (workspace_id, lane, topic)
VALUES (draftly_workspace(), 'social', 'social pack') RETURNING id AS social_piece \gset
INSERT INTO source_documents (workspace_id, piece_id, kind, body)
VALUES (draftly_workspace(), :'social_piece', 'brief', 'One source') RETURNING id AS social_source \gset
-- Historical inserts have no format and remain readable.
INSERT INTO adaptations (workspace_id, source_document_id, platform, body)
VALUES (draftly_workspace(), :'social_source', 'instagram', 'Legacy caption');
DO $$
BEGIN
  IF (SELECT count(*) FROM adaptations WHERE content_format IS NULL) <> 1 THEN
    RAISE EXCEPTION 'format-less legacy adaptation is missing';
  END IF;
END $$;
-- Seal five adaptations from one source, with separate formats for Instagram.
INSERT INTO source_documents (workspace_id, piece_id, kind, body)
VALUES (draftly_workspace(), :'social_piece', 'brief', 'One source for five formats')
RETURNING id AS format_source \gset
INSERT INTO adaptations (workspace_id, source_document_id, platform, content_format, body) VALUES
  (draftly_workspace(), :'format_source', 'linkedin', 'educational_post', 'LinkedIn'),
  (draftly_workspace(), :'format_source', 'x', 'short_post', 'X'),
  (draftly_workspace(), :'format_source', 'instagram', 'reel_script', 'Instagram Reel'),
  (draftly_workspace(), :'format_source', 'instagram', 'story_outline', 'Instagram Story'),
  (draftly_workspace(), :'format_source', 'youtube', 'shorts_script', 'YouTube Short');
SELECT draftly_register_draft(:'format_source', true);
INSERT INTO calendar_slots (workspace_id, slot_on, topic, content_plan_id)
SELECT draftly_workspace(), '2026-12-15', 'Example', id FROM content_plan
WHERE origin_piece_id = :'plan_piece' RETURNING id AS slot_id \gset
SELECT draftly_link_slot(:'slot_id', :'social_piece');

DO $$
BEGIN
  IF (SELECT count(*) FROM pieces WHERE status = 'handed_back') <> 1
     OR (SELECT count(*) FROM approvals WHERE draft_version_id IS NOT NULL) <> 1
     OR (SELECT count(*) FROM draft_versions WHERE cardinality(adaptation_ids) = 5) <> 1
     OR (SELECT count(*) FROM calendar_slots WHERE piece_id IS NOT NULL AND content_plan_id IS NOT NULL) <> 1 THEN
    RAISE EXCEPTION 'workflow records are incomplete';
  END IF;
  BEGIN
    INSERT INTO pieces (workspace_id, lane)
    VALUES ('20000000-0000-4000-8000-000000000002', 'direct');
    RAISE EXCEPTION 'writer inserted into another workspace';
  EXCEPTION WHEN insufficient_privilege THEN NULL;
  END;
END $$;
-- A later complete version becomes active while prior rows remain readable.
SELECT draftly_save_plan(
  'refreshed plan',
  '[{"keyword":"new keyword"}]',
  '[{"cluster_name":"New cluster","primary_keyword":"new keyword"}]',
  '[{"cluster_name":"New cluster","suggested_title":"New plan","target_keyword":"new keyword"}]'
);
DO $$
BEGIN
  IF (SELECT count(*) FROM seo_plan_versions) <> 2
     OR (SELECT count(*) FROM content_plan) <> 2
     OR NOT EXISTS (
       SELECT FROM active_seo_plans a JOIN pieces p ON p.id = a.origin_piece_id
       WHERE p.topic = 'refreshed plan'
     ) THEN
    RAISE EXCEPTION 'latest complete plan did not replace the active selection';
  END IF;
END $$;
RESET SESSION AUTHORIZATION;

SET SESSION AUTHORIZATION :"board_role";
DO $$
BEGIN
  IF (SELECT count(*) FROM adaptations WHERE platform = 'instagram'
      AND content_format IN ('reel_script','story_outline')) <> 2 THEN
    RAISE EXCEPTION 'board reader cannot distinguish Instagram formats';
  END IF;
  IF (SELECT count(*) FROM workspaces) <> 1 OR has_table_privilege(current_user, 'pieces', 'INSERT') THEN
    RAISE EXCEPTION 'board must be a scoped reader';
  END IF;
END $$;
RESET SESSION AUTHORIZATION;
ROLLBACK;
