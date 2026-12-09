# Social lane

One idea adapted to more than one network.

## Inputs

The owner's note or topic. The network list. If they say "social" and do not name networks, use LinkedIn, X, and an Instagram caption. Workspace voice, when it exists.

## Template

Use the copy in this repo: [skills/multi-brand-content-pipeline/SKILL.md](../skills/multi-brand-content-pipeline/SKILL.md).

Upstream, pinned: https://github.com/mohamadreza-rezaei/content-crew at commit `81495bd`. Do not search for another content-crew skill.

LinkedIn templates, the hook log, and the image rules are in [skills/multi-brand-content-pipeline/references/](../skills/multi-brand-content-pipeline/references/).

## Stages

1. Write one source brief: verified claims only, the angle, and what must not be invented. Insert one `source_documents` row (`kind = brief`) and one `pieces` row (`lane = social`).
2. Adapt from that brief with the Content Crew skill: one `adaptations` row per network, all with the same `source_document_id`. LinkedIn uses one of the four templates in `references/linkedin-templates.md`. Hashtags stay out of the body. Links stay out of the body.
3. Persian lines do not start with a Latin word, a URL, a hashtag, or an emoji. Load [skills/persian-writing/SKILL.md](../skills/persian-writing/SKILL.md) for Persian.
4. Humanize each adaptation once with [skills/humanizer/SKILL.md](../skills/humanizer/SKILL.md), then [skills/stop-slop/SKILL.md](../skills/stop-slop/SKILL.md). Do not write a full article per network. Do not build a keyword plan for this pack.
5. A website article in the same request is a separate SEO piece. It does not cause a second brief and it does not cause a keyword run for the social rows.
6. Show every exact text. Status `awaiting_approval`.

## Stored tables

`pieces`, `source_documents`, `adaptations`, `agent_events`.

## Stop

No keyword engine. No second source brief for the same pack. No publish. X is handed back for the owner to post unless they already connected a publisher and approved this pack in their own words.
