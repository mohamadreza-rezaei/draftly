# SEO lane

Blog post, product page, or landing page.

## Inputs

Workspace `profile`, `profile_fetched_at`, `voice`, and any `content_plan` rows. The page kind. Default content type: product page is commercial, article is informational. Say that default; do not open a form.

## Stages

1. If `profile_fetched_at` is null, stop and tell the owner the site profile is missing. v1 does not crawl. Do not call Scrape.do.
2. If no `content_plan` row exists, or the owner said the plan is stale, build one plan from the cached profile using the PGP Module B pattern in `module-pgp-b.prompt.md`. Store keywords, clusters, and plan rows with `origin_piece_id` set to this piece. Leave `search_volume` null and `volume_is_measured` false unless a measured source was actually queried. If a plan exists and the owner did not mark it stale, read it and insert no new keyword or plan rows.
3. Write a content brief, then the draft, using the Module C brief and article pattern in `module-pgp-c.prompt.md`. On-page structure may use `marketingskills` and `claude-seo`.
4. A separate quality pass, not the same call that wrote the draft. Record `passed_quality_check` and `quality_issues` on the `agent_events.detail` for this piece. If it fails, revise once. Then stop.
5. Images only after the text passes, and only for a long article: one image per heading section. A product page in v1 is text only.
6. Insert `pieces` (`lane = seo`) and `source_documents` (`kind = article` or `brief`). Set status to `awaiting_approval` and show the exact text.

## Stored tables

`pieces`, `source_documents`, `agent_events`. `keywords_raw`, `topic_clusters`, and `content_plan` only in stage 2 when the plan is missing or stale.

## Stop

Do not crawl a fresh profile. Do not rebuild a fresh plan. Do not generate images before the quality pass. Do not publish from this playbook.
