# Direct lane

Email, letter, proposal, one caption, one post.

## Inputs

The owner's request. Optional workspace `voice` and `audience`. Topic is the workspace topic unless this request overrides it.

## Stages

1. If `voice` is empty, ask at most three questions: who it is for, what must be true, what the reader should do. Stop until they answer. If `voice` is present, ask nothing.
2. Draft once, in that voice. Two model calls for the whole job: this draft, then the humanize pass. No third call.
3. Humanize with [skills/humanizer/SKILL.md](../skills/humanizer/SKILL.md), then the footprint check in [skills/stop-slop/SKILL.md](../skills/stop-slop/SKILL.md). Persian output also follows [skills/persian-writing/SKILL.md](../skills/persian-writing/SKILL.md). The URLs are in [skills/CATALOG.md](../skills/CATALOG.md). Do not open a different humanizer or Persian-writing repository.
4. Insert one `pieces` row with `lane = direct` and one `source_documents` row (`kind` is `email`, `letter`, `proposal`, or `brief` for a caption).
5. Set status to `awaiting_approval` and show the exact text.

## Stored tables

`pieces`, `source_documents`, `agent_events`. Nothing else.

## Stop

Do not crawl. Do not insert `keywords_raw`, `topic_clusters`, `content_plan`, or `calendar_slots`. Do not publish.
