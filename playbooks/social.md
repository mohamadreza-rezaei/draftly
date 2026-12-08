# Social lane

One idea adapted to more than one network.

## Inputs

The owner's note or topic. The network list. If they say "social" and do not name networks, use LinkedIn, X, and an Instagram caption. Workspace voice, when it exists.

## Stages

1. Write one source brief: verified claims only, the angle, and what must not be invented. Insert one `source_documents` row (`kind = brief`) and one `pieces` row (`lane = social`).
2. Adapt from that brief with Content Crew (`multi-brand-content-pipeline`): one `adaptations` row per network, all with the same `source_document_id`. LinkedIn uses one of the four Content Crew templates. Hashtags stay out of the body. Links stay out of the body.
3. Persian lines do not start with a Latin word, a URL, a hashtag, or an emoji.
4. Humanize each adaptation once. Do not write a full article per network.
5. A website article in the same request is a separate SEO piece. It does not cause a second brief and it does not cause a keyword run for the social rows.
6. Show every exact text. Status `awaiting_approval`.

## Stored tables

`pieces`, `source_documents`, `adaptations`, `agent_events`.

## Stop

No keyword engine. No second source brief for the same pack. No publish. X is handed back for the owner to post unless they already connected a publisher and approved this pack in their own words.
