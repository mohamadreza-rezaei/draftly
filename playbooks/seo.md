# SEO lane

Blog post, product page, landing page, or site profile and content plan.

## Stages

1. Read the bound workspace and highest-ID row in `workspace_profiles`. Use the legacy profile on `workspaces` when it has a fetched timestamp and no revision exists. Reuse the profile unless the owner marks it stale. For a first or stale profile, fetch the public URL according to [Module A](../templates/instructions/module-a-site-profile.md). Save a new profile revision. If the site fails, stop and report the failure.
2. Read the completed version in `active_seo_plans`. Get the matching rows in all three plan tables using `origin_piece_id IS NOT DISTINCT FROM active_seo_plans.origin_piece_id`. When the owner marks the plan stale or no completed version exists, run [Module B](../templates/instructions/module-b-keyword-plan.md) and call `draftly_save_plan` once. For a plan-only request, store the exact plan shown to the owner as a brief on the returned plan piece, register the version, and stop before drafting an article.
3. For a page request, use the relevant plan row and [Module C's sequence](../templates/instructions/orchestrator.md). Product pages default to commercial and articles to informational. Follow [language routing](../TOOLS.md#language-routing): Persian Writing before drafting and Persian Humanizer for Persian rewrites; original Humanizer for English only. Apply stop-slop (Anti-Suffix) to both languages, including any revision. Write a brief and draft, humanize, then run a separate text-quality pass. If it fails, revise once and recheck using the same rules. Generate images only after text passes, only for eligible long articles. Check any generated images separately.
4. Save the page in its own SEO piece and insert the exact final text as a source document. Register the source with `draftly_register_draft`, passing true for a passing draft and false if it still needs revision. Show the exact text. Include the version ID when requesting approval. Store level, issues and pass/fail on `agent_events.detail`.
5. If the request came from a confirmed calendar slot, link the piece with `draftly_link_slot`. For delivery after explicit approval, use [Module D](../templates/instructions/module-d-delivery.md).

Do not invent search volume or publish from this playbook.
