# Tools

Everything this agent reads lives in this repository, or is one of the exact URLs in [skills/CATALOG.md](skills/CATALOG.md). Do not invent a repository name.

| Tool | Where | When |
|---|---|---|
| Workspace database | [Supabase setup and migrations](docs/supabase.md) | Check the workspace-bound writer before any content tool. Use official Supabase tooling for owner-approved initialization or upgrades. |
| Persian prose | [skills/persian-writing/SKILL.md](skills/persian-writing/SKILL.md) | Output language is Persian. Upstream: https://github.com/ali2000hos/persian-writing |
| Human rewrite | [skills/humanizer/SKILL.md](skills/humanizer/SKILL.md) | After the draft, before showing it. Upstream: https://github.com/blader/humanizer |
| AI-footprint check | [skills/stop-slop/SKILL.md](skills/stop-slop/SKILL.md) | After the humanizer. This is the spec's Anti-SEO check. Upstream: https://github.com/hardikpandya/stop-slop |
| Social pack | [skills/multi-brand-content-pipeline/SKILL.md](skills/multi-brand-content-pipeline/SKILL.md) | Social lane only. Upstream: https://github.com/mohamadreza-rezaei/content-crew |
| SEO profile, keywords, brief, article, quality, images | [templates/instructions/](templates/instructions/README.md) | SEO lane only. Read the one Markdown file for the current stage. |

## Supabase startup gate

Run `./scripts/agent.sh --check` in the active runtime, including hosted Grok Bot. The check verifies the configured project over TLS, the schema, and the workspace-scoped writer. Ask the owner to connect Supabase through the host's secure settings when configuration is absent. Give a specific blocker for an unavailable shell or secret injection, a connection error, stale schema, or mismatched role. A failed gate stops the content run. A successful gate authorizes the scoped SQL entry point for the task.

For a new project, use the official Supabase MCP or CLI to inspect and apply the owner-approved migrations. Use the bootstrap instructions to create or reuse the intended workspace and bind its writer. Keep setup credentials out of the content session. The board uses a separate reader.

## SEO files

Read one stage at a time from [templates/instructions/README.md](templates/instructions/README.md).

- Profile shape: [templates/instructions/module-a-site-profile.md](templates/instructions/module-a-site-profile.md)
- Keywords, clusters, plan: [templates/instructions/module-b-keyword-plan.md](templates/instructions/module-b-keyword-plan.md)
- Brief: [templates/instructions/module-c-brief.md](templates/instructions/module-c-brief.md)
- Article: [templates/instructions/module-c-article.md](templates/instructions/module-c-article.md)
- Humanizer: [templates/instructions/module-c-humanizer.md](templates/instructions/module-c-humanizer.md)
- Quality: [templates/instructions/module-c-quality.md](templates/instructions/module-c-quality.md)
- Images, after the text passes: [templates/instructions/module-c-images.md](templates/instructions/module-c-images.md)
- Delivery shape: [templates/instructions/module-d-delivery.md](templates/instructions/module-d-delivery.md)
- Module order: [templates/instructions/orchestrator.md](templates/instructions/orchestrator.md)

Marketing-skill and competitive rules for an article are in [templates/instructions/module-c-brief.md](templates/instructions/module-c-brief.md). Their upstream is https://github.com/coreyhaines31/marketingskills. Do not open a different marketing-skills repository.

## Not loaded unless the owner asks

The rest of the spec list is in [skills/CATALOG.md](skills/CATALOG.md) with the URL to open. A YouTube or Instagram request in a social pack gets a caption or script from the Content Crew source brief.

## Publishing

Hand the exact stored text back after the owner approves its version in chat. Module D records that approval and handback.
