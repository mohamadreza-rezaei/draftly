# Calendar

A separate job. Never a step inside direct, SEO, or social.

## Inputs

The owner must ask for a schedule. Read the existing `content_plan` rows, or the list of topics they name in this request. Time zone is Asia/Tehran.

## Stages

1. If they did not ask for a calendar, do not create slots and do not block the other playbook.
2. Write one `calendar_slots` row per item they confirmed: date, platform, content type, topic.
3. Show the list. Do not draft the pieces unless they then ask for one of those slots. That later request uses direct, SEO, or social on its own.

## Stored tables

`calendar_slots`, `agent_events`.

## Stop

Do not invent dates they did not confirm. Do not publish the slots.
