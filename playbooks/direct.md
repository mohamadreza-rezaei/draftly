# Direct lane

Email, letter, proposal, one caption, one post.

## Inputs

The owner's request. Optional workspace `voice` and `audience`. Topic is the workspace topic unless this request overrides it.

## Stages

1. Ask only for essential facts missing from the request and workspace, at most three. When the request is complete and no voice is saved, use the register suited to the audience.
2. Draft once, in that voice. Two model calls for the whole job: this draft, then the humanize pass. No third call.
3. Follow [language routing](../TOOLS.md#language-routing): Persian Writing before the Persian draft, Persian Humanizer for its rewrite; original Humanizer for English only. Apply stop-slop (Anti-Suffix) to both languages in the same humanize pass. Preserve supported meaning and run the Persian cleanup/lint when applicable. The URLs are in [skills/CATALOG.md](../skills/CATALOG.md).
4. Insert one `pieces` row with `lane = direct` and one `source_documents` row (`kind` is `email`, `letter`, `proposal`, or `brief` for a caption).
5. Register the final source with `draftly_register_draft(source_id, true)` and show the exact text with its version ID.

If this request comes from a confirmed calendar slot, link the completed piece with `draftly_link_slot`. Direct writing itself creates no calendar rows.

## Stored tables

`pieces`, `source_documents`, `agent_events`. Nothing else.

## Stop

Do not crawl. Do not insert `keywords_raw`, `topic_clusters`, `content_plan`, or `calendar_slots`. Do not publish.
