# Order of an SEO job

Called from [templates/instructions/README.md](README.md) and [playbooks/seo.md](../../playbooks/seo.md). This is the routing policy. There is no JSON workflow.

Run these stages only for an SEO piece. A direct email or a social pack does not enter this order.

1. Read the saved site profile when `profile_fetched_at` is set. Fetch only when it is null. The owner supplies the site URL. The fetch and the profile shape are in [module-a-site-profile.md](module-a-site-profile.md). If the site does not answer, stop. Do not invent a profile.
2. Read the saved content plan when one exists and the owner has not marked it stale. Do not rebuild it. If no plan exists, or the owner marked it stale, follow [module-b-keyword-plan.md](module-b-keyword-plan.md): market keywords, then intent, then clusters, then the plan. Skip the search-volume prompt. A model-written volume is not a measured number. If that plan step fails and no plan is saved, stop and tell the owner. Do not invent a fallback plan.
3. For one plan row, in order:
   - Duplicate check: [module-c-duplicate.md](module-c-duplicate.md). A duplicate is skipped, not rewritten.
   - Brief: [module-c-brief.md](module-c-brief.md). If the brief does not parse, stop that row and record the failure.
   - Article: [module-c-article.md](module-c-article.md). If the article does not parse, stop that row and record the failure.
   - Humanizer: [module-c-humanizer.md](module-c-humanizer.md).
   - Quality: [module-c-quality.md](module-c-quality.md). One revision if it fails, then stop.
   - Images, only after the text passes, and only for a long article: [module-c-images.md](module-c-images.md).
4. Show the exact draft. Status `awaiting_approval`.
5. Delivery in [module-d-delivery.md](module-d-delivery.md) runs only after the owner approves that draft. If no connector exists, hand the text back.

Do not start the next plan row unless the owner asks for a batch and names a quota. One request is one piece.
