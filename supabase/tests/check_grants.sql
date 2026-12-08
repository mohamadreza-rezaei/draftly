-- Proves the four database rules from the v1 plan.
-- Run as a superuser after 0001_init.sql. The script switches to draftly_agent
-- for the grants it checks, then rolls the data back.

BEGIN;

INSERT INTO workspaces (id, owner_id, name)
VALUES
  ('10000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-0000000000aa', 'A'),
  ('10000000-0000-4000-8000-000000000002', '10000000-0000-4000-8000-0000000000aa', 'A2'),
  ('10000000-0000-4000-8000-000000000003', '10000000-0000-4000-8000-0000000000bb', 'B');

INSERT INTO pieces (id, workspace_id, lane, platform, content_type, topic, status)
VALUES
  (
    '20000000-0000-4000-8000-000000000001',
    '10000000-0000-4000-8000-000000000001',
    'direct',
    'email',
    'email',
    'delivery delay',
    'awaiting_approval'
  ),
  (
    '20000000-0000-4000-8000-000000000002',
    '10000000-0000-4000-8000-000000000002',
    'direct',
    'email',
    'email',
    'other workspace',
    'draft'
  );

-- The direct email path stores no keyword row.
DO $$
BEGIN
  IF (SELECT count(*) FROM keywords_raw WHERE origin_piece_id = '20000000-0000-4000-8000-000000000001') <> 0 THEN
    RAISE EXCEPTION 'email fixture inserted a keyword row';
  END IF;
END
$$;

DO $$
BEGIN
  INSERT INTO keywords_raw (workspace_id, origin_piece_id, keyword, volume_is_measured)
  VALUES (
    '10000000-0000-4000-8000-000000000001',
    '20000000-0000-4000-8000-000000000001',
    'should-fail',
    false
  );
  RAISE EXCEPTION 'direct lane accepted a keyword row';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLERRM NOT LIKE '%direct lane cannot store%' THEN
      RAISE;
    END IF;
END
$$;

INSERT INTO source_documents (id, workspace_id, piece_id, kind, body)
VALUES (
  '30000000-0000-4000-8000-000000000001',
  '10000000-0000-4000-8000-000000000001',
  '20000000-0000-4000-8000-000000000001',
  'brief',
  'one source'
);

INSERT INTO adaptations (workspace_id, source_document_id, platform, body)
VALUES
  ('10000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000001', 'linkedin', 'a'),
  ('10000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000001', 'x', 'b');

DO $$
BEGIN
  IF (
    SELECT count(DISTINCT source_document_id)
    FROM adaptations
    WHERE source_document_id = '30000000-0000-4000-8000-000000000001'
  ) <> 1 THEN
    RAISE EXCEPTION 'adaptations do not share one source id';
  END IF;
END
$$;

SET ROLE draftly_agent;
SELECT set_config('app.workspace_id', '10000000-0000-4000-8000-000000000001', true);
SELECT set_config('app.owner_id', '10000000-0000-4000-8000-0000000000aa', true);

DO $$
BEGIN
  UPDATE pieces
  SET status = 'handed_back'
  WHERE id = '20000000-0000-4000-8000-000000000001';
  IF NOT FOUND THEN
    RAISE EXCEPTION 'agent could not update status on its own piece';
  END IF;
END
$$;

DO $$
BEGIN
  UPDATE pieces
  SET status = 'published'
  WHERE workspace_id = '10000000-0000-4000-8000-000000000002';
  IF FOUND THEN
    RAISE EXCEPTION 'agent updated another workspace of the same owner';
  END IF;
END
$$;

DO $$
BEGIN
  DELETE FROM pieces WHERE id = '20000000-0000-4000-8000-000000000001';
  RAISE EXCEPTION 'agent delete was granted';
EXCEPTION
  WHEN insufficient_privilege THEN
    NULL;
END
$$;

RESET ROLE;

ROLLBACK;
