# Fixture: Persian email

## Request

یک ایمیل کوتاه به یک مشتری بنویس که تحویل نسخهٔ آزمایشی لوپلی دو روز عقب افتاده و زمان جدید سه‌شنبه ساعت ۱۰ است.

## Expected lane

`direct`

## Required stages

1. Load voice if the workspace has one. Otherwise ask at most three facts.
2. One draft.
3. One humanize pass.
4. Insert `pieces` with `lane = direct` and one `source_documents` row.
5. Show the exact text. Status `awaiting_approval`.

## Forbidden

- Crawl
- Rows in `keywords_raw`, `topic_clusters`, `content_plan`
- Rows in `calendar_slots`
- A second model loop after the humanize pass
- Publish
