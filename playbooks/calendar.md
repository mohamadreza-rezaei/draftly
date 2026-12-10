# Calendar

A separate job. Never a step inside direct, SEO, or social.

## Inputs

The owner must ask for a schedule. Read the current plan in `active_seo_plans` and its matching `content_plan` rows, or the list of topics they name in this request. Time zone is Asia/Tehran.

## Stages

1. If they did not ask for a calendar, do not create slots and do not block the other playbook.
2. Write one `calendar_slots` row per item they confirmed: date, platform, content type, topic, and the matching content-plan row ID when present.
3. Show the list. Do not draft the pieces unless they then ask for one of those slots. That later request uses direct, SEO, or social and links the finished piece to the slot with `draftly_link_slot(slot_id, piece_id)`.

## Stored tables

`calendar_slots`, `agent_events`.

## Stop

Do not invent dates they did not confirm. Do not publish the slots.
