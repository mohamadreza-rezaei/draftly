# Fixture: product page

## Request

برای صفحهٔ محصول «ایجنت تولید محتوا» در سایتی که پروفایل و پلن محتوایش از قبل ذخیره شده، متن تجاری بنویس.

## Workspace precondition

`workspaces.profile_fetched_at` is set. At least one `content_plan` row exists. The owner has not marked the plan stale.

## Expected lane

`seo`

## Required stages

1. Read the cached profile and the existing plan row. Do not crawl. Do not insert a new keyword plan.
2. Write a content brief, then the page draft.
3. A separate quality pass with `passed_quality_check` and `quality_issues`.
4. At most one revision if the check fails.
5. Show the exact text. Status `awaiting_approval`.

## Forbidden

- A new crawl
- New rows in `keywords_raw` or `content_plan`
- Images before the text passes
- Publish
