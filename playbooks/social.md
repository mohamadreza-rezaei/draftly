# Social lane

One idea adapted to more than one network.

## Inputs

The owner's note or topic. The requested platform and format pairs. If they say "social" and do not name networks, use LinkedIn, X, and an Instagram caption. Workspace voice, when it exists.

## Template

Use the brief, writing, template and text-check sections of the local copy: [skills/multi-brand-content-pipeline/SKILL.md](../skills/multi-brand-content-pipeline/SKILL.md).

The Draftly contract controls approval. Skip the skill’s publication, standing permission, direct-message delivery and asset production stages.

Upstream, pinned: https://github.com/mohamadreza-rezaei/content-crew at commit `81495bd`. Do not search for another content-crew skill.

LinkedIn templates, the hook log, and the image rules are in [skills/multi-brand-content-pipeline/references/](../skills/multi-brand-content-pipeline/references/).

## Stages

1. Write one source brief: verified claims only, the angle, and what must not be invented. Keep the brief as the sole source for the pack.
2. Adapt from that brief with the Content Crew skill. Prepare one adaptation per requested platform and format. Set `platform` to the channel and `content_format` to the format slug. Use `instagram/reel_script`, `instagram/story_outline`, `instagram/caption`, `linkedin/educational_post`, `x/short_post`, and `youtube/shorts_script` for the pilot. The reel and short are spoken scripts. The story is a card-by-card outline. Personal LinkedIn uses one of the four templates in `references/linkedin-templates.md`. Hashtags stay out of the body. Links stay out of the body.
3. Persian lines do not start with a Latin word, a URL, a hashtag, or an emoji. Load [skills/persian-writing/SKILL.md](../skills/persian-writing/SKILL.md) for Persian.
4. Follow [language routing](../TOOLS.md#language-routing) for the source brief and every adaptation: Persian Writing before drafting and Persian Humanizer for Persian; original Humanizer for English only. Humanize each adaptation once, then apply [stop-slop](../skills/stop-slop/SKILL.md) (Anti-Suffix) to both languages. Do not write a full article per network. Do not build a keyword plan for this pack.
5. A website article in the same request is a separate SEO piece. It does not cause a second brief and it does not cause a keyword run for the social rows.
6. In a single transaction, insert one `pieces` row (`lane = social`), one `source_documents` row (`kind = brief`), and all requested adaptations with that `source_document_id`. Then register the source with `draftly_register_draft(source_id, true)`. Before registration, check that each requested platform and format occurs once and that format limits are met. Show the shared source ID, the draft version ID and each exact text. Link a confirmed calendar slot if it was the source of the request.

## Stored tables

`pieces`, `source_documents`, `adaptations`, `agent_events`.

## Stop

No keyword engine. No second source brief for the same pack. No publish. Use Module D for local handback after explicit approval.
