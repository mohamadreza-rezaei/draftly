# Tools

Everything this agent reads lives in this repository, or is one of the exact URLs in [skills/CATALOG.md](skills/CATALOG.md). Do not invent a repository name.

| Tool | Where | When |
|---|---|---|
| Workspace database | [Supabase setup and migrations](docs/supabase.md) | Check the workspace-bound writer before any content tool. Use official Supabase tooling for owner-approved initialization or upgrades. |
| Persian prose | [skills/persian-writing/SKILL.md](skills/persian-writing/SKILL.md) | Output language is Persian. Upstream: https://github.com/ali2000hos/persian-writing |
| Persian human rewrite | [skills/persian-humanizer/SKILL.md](skills/persian-humanizer/SKILL.md) | Required after every Persian draft. Upstream: https://github.com/mohamadreza-rezaei/persian-humanizer |
| English human rewrite | [skills/humanizer/SKILL.md](skills/humanizer/SKILL.md) | English drafts only, before showing them. Upstream: https://github.com/blader/humanizer |
| AI-footprint check | [skills/stop-slop/SKILL.md](skills/stop-slop/SKILL.md) | Every language, after its humanizer. This is the Anti-Suffix / Anti-SEO footprint check. Upstream: https://github.com/hardikpandya/stop-slop |
| Social pack | [skills/multi-brand-content-pipeline/SKILL.md](skills/multi-brand-content-pipeline/SKILL.md) | Social lane only. Upstream: https://github.com/mohamadreza-rezaei/content-crew |
| SEO profile, keywords, brief, article, quality, images | [templates/instructions/](templates/instructions/README.md) | SEO lane only. Read the one Markdown file for the current stage. |

## Language routing

Choose by the deliverable's language, not the language of the owner's request. Apply this to all lanes, source briefs, plans shown as prose, adaptations and revisions. For a multilingual pack, route each text separately.

| Deliverable | Drafting | Rewrite | Final footprint check |
|---|---|---|---|
| Persian | Read [Persian Writing](skills/persian-writing/SKILL.md) and its relevant references before drafting | Read and apply [Persian Humanizer](skills/persian-humanizer/SKILL.md), including `references/style.md` and `references/lexicon.md` | Apply [stop-slop](skills/stop-slop/SKILL.md) |
| English | Use the saved voice and lane brief; no Persian skills | Read and apply the original [Humanizer](skills/humanizer/SKILL.md) | Apply [stop-slop](skills/stop-slop/SKILL.md) |

Persian Writing governs register, orthography and RTL. Persian Humanizer governs contextual rewriting, translation artifacts, natural collocations and preserving the author's voice. They overlap on filler and AI tells; use both. Do not load or substitute the original English Humanizer for Persian, including the English `humanizerTells` embedded in the legacy SEO brief. For English, the original Humanizer is the only humanizer required.

The owner's “Anti-Suffix” refers here to the existing stop-slop footprint check (called Anti-SEO in the original spec). Apply it to both languages within the same rewrite pass. Fidelity and the requested register take priority over mechanical bans: preserve meaningful qualifiers, necessary passive voice when the actor is unknown, real three-item lists, direct quotes, code, identifiers, technical UI labels and link targets. Never invent an actor or strengthen a claim to satisfy stop-slop.

After the final Persian rewrite, run the bundled Persian Writing cleanup and lint on the draft file, fix contextual issues, and compare the final text with the source. Keep structured data and literal material intact. A revision repeats this language route before quality review; it does not add an extra generation pass to the direct lane.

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
