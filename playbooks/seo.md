# SEO lane

Blog post, product page, or landing page.

## Inputs

Workspace `profile`, `profile_fetched_at`, `voice`, and any `content_plan` rows. The page kind. Default content type: product page is commercial, article is informational. Say that default. Do not open a form.

## Template

Read one stage file from [templates/instructions/](../templates/instructions/README.md). The order is [templates/instructions/orchestrator.md](../templates/instructions/orchestrator.md). Early PGP prompt markdown files are not in this repo.

## Stages

1. Resolve the workspace. If the owner did not name an id and exactly one workspace exists, use that row. Do not ask for the id. If `profile_fetched_at` is set and the owner did not say the profile is stale, read `profile` and skip the fetch. If it is null, the owner only supplies the site URL. Fetch that public site, following [templates/instructions/module-a-site-profile.md](../templates/instructions/module-a-site-profile.md). Save the result on `workspaces.profile`, save the URL on `site_url`, and set `profile_fetched_at`. Do not call Scrape.do. Do not ask the owner to paste a profile or seed keywords. If the site does not answer, stop and say the fetch failed. Do not invent a profile.
2. If no `content_plan` row exists, or the owner said the plan is stale, read [templates/instructions/module-b-keyword-plan.md](../templates/instructions/module-b-keyword-plan.md) and follow market keywords, then intent, then clustering, then the content plan. Skip the search-volume prompt. A model-written volume is not measured search volume. Store keywords, clusters, and plan rows with `origin_piece_id` set to this piece. Leave `search_volume` null and `volume_is_measured` false. If a plan exists and the owner did not mark it stale, read it and insert no new keyword or plan rows. A request that only asks for the profile and the plan stops here: insert one `pieces` row (`lane = seo`, `content_type = plan`), show the plan, and do not write the article.
3. Write a content brief from [templates/instructions/module-c-brief.md](../templates/instructions/module-c-brief.md), then the draft from [templates/instructions/module-c-article.md](../templates/instructions/module-c-article.md). The brief file already contains the marketing-skill, competitive, anti-slop, and Persian fragments. The upstream list is [skills/CATALOG.md](../skills/CATALOG.md). https://github.com/coreyhaines31/marketingskills is the marketing-skills URL. https://github.com/AgricIDaniel/claude-seo is the SEO skill URL, and only if the brief file does not cover the page.
4. Humanize with [templates/instructions/module-c-humanizer.md](../templates/instructions/module-c-humanizer.md) and [skills/humanizer/SKILL.md](../skills/humanizer/SKILL.md). Then run a separate quality pass from [templates/instructions/module-c-quality.md](../templates/instructions/module-c-quality.md), not the same call that wrote the draft. Record `passed_quality_check` and `quality_issues` on `agent_events.detail`. If it fails, revise once. Then stop.
5. Images only after the text passes, and only for a long article. Follow [templates/instructions/module-c-images.md](../templates/instructions/module-c-images.md). A product page in v1 is text only.
6. Insert `pieces` (`lane = seo`) and `source_documents` (`kind = article` or `brief`). Set status to `awaiting_approval` and show the exact text.

## Stored tables

`pieces`, `source_documents`, `agent_events`. `keywords_raw`, `topic_clusters`, and `content_plan` only in stage 2 when the plan is missing or stale.

## Stop

Do not fetch again when `profile_fetched_at` is already set. Do not rebuild a fresh plan. Do not generate images before the quality pass. Do not publish from this playbook. Delivery after approval is described in [templates/instructions/module-d-delivery.md](../templates/instructions/module-d-delivery.md).
