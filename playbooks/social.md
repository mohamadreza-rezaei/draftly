# Social lane

One idea adapted to more than one network.

## Inputs

The owner's note or topic. The network list. If they say "social" and do not name networks, use LinkedIn, X, and an Instagram caption. Workspace voice, when it exists.

## Template

Use the brief, writing, template and text-check sections of the local copy: [skills/multi-brand-content-pipeline/SKILL.md](../skills/multi-brand-content-pipeline/SKILL.md).

The Draftly contract controls approval. Skip the skill’s publication, standing permission, direct-message delivery and asset production stages.

Upstream, pinned: https://github.com/mohamadreza-rezaei/content-crew at commit `81495bd`. Do not search for another content-crew skill.

LinkedIn templates, the hook log, and the image rules are in [skills/multi-brand-content-pipeline/references/](../skills/multi-brand-content-pipeline/references/).

## Stages

1. Write one source brief: verified claims only, the angle, and what must not be invented. Insert one `pieces` row (`lane = social`), then one `source_documents` row (`kind = brief`) with that piece ID.
2. Adapt from that brief with the Content Crew skill: one `adaptations` row per network, all with the same `source_document_id`. Personal LinkedIn uses one of the four templates in `references/linkedin-templates.md`. Hashtags stay out of the body. Links stay out of the body.
3. Persian lines do not start with a Latin word, a URL, a hashtag, or an emoji. Load [skills/persian-writing/SKILL.md](../skills/persian-writing/SKILL.md) for Persian.
4. Humanize each adaptation once with [skills/humanizer/SKILL.md](../skills/humanizer/SKILL.md), then [skills/stop-slop/SKILL.md](../skills/stop-slop/SKILL.md). Do not write a full article per network. Do not build a keyword plan for this pack.
5. A website article in the same request is a separate SEO piece. It does not cause a second brief and it does not cause a keyword run for the social rows.
6. Register the source with `draftly_register_draft(source_id, true)` after all adaptations are stored. Show the version ID and each exact text. Link a confirmed calendar slot if it was the source of the request.

## Stored tables

`pieces`, `source_documents`, `adaptations`, `agent_events`.

## Stop

No keyword engine. No second source brief for the same pack. No publish. Use Module D for local handback after explicit approval.
