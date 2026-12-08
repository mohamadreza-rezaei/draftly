# Tools

| Tool | Access | When |
|---|---|---|
| Workspace database | insert new rows; update status on the row created in this run | After the lane is chosen |
| `persian-writing` | read | Output language is Persian |
| `humanizer` | read | After the draft, before showing it |
| `stop-slop` | read | After humanizer, as the anti-AI footprint check |
| Content Crew `multi-brand-content-pipeline` | read | Social lane only |
| PGP prompts `module-pgp-b.prompt.md`, `module-pgp-c.prompt.md` | read | SEO lane only, as the brief and quality pattern |
| `marketingskills`, `claude-seo` | read | SEO lane only, when the on-page piece needs them |
| Site crawl or keyword metrics | not in v1 | Do not call Scrape.do and do not invent search volume |

## Not loaded in v1

Hormozi, ads, ADHD, Agent Reach, YouTube automation packs, extra LinkedIn or Instagram skill repos. A YouTube or Instagram request in a social pack gets a caption or script from the source brief.

## Peers

Content Crew writes the social adaptations. This agent does not publish. A connected publisher may run only after the owner approves the exact text in this chat.
