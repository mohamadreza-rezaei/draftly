-- One empty workspace so a first session has somewhere to write.
-- Replace owner_id with the real auth user before production use.

INSERT INTO workspaces (id, owner_id, name, topic)
VALUES (
  '00000000-0000-4000-8000-000000000001',
  '00000000-0000-4000-8000-0000000000aa',
  'Primary',
  NULL
)
ON CONFLICT (id) DO NOTHING;
