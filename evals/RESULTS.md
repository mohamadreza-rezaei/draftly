# Contract walkthrough

Date: 2026-12-09. No model call, no customer key, no publish. Each fixture was checked against `AGENTS.md` and its playbook. The database rules were executed in Postgres 16.

## email-direct

Pass. An email is lane `direct`. The playbook loads voice or asks at most three facts, drafts once, humanizes once, stores one piece and one source, and stops at `awaiting_approval`. Crawl, keyword tables, and calendar slots are in the playbook stop list. `keywords_raw` also rejects a row whose `origin_piece_id` is a direct piece. The stop-slop check reads that same draft. It is not a third generation.

## product-page-seo

Pass. A product page is commercial SEO. With `profile_fetched_at` set and a plan already stored, the playbook reads both and inserts no crawl and no new keyword or plan rows. Quality is a separate pass recorded on `agent_events.detail`, with one revision at most. Images wait until the text passes, and a product page in v1 stays text.

## social-pack

Pass. One `source_documents` row feeds every adaptation. The grant check inserted two adaptations on one source id. The playbook names LinkedIn, X, and an Instagram caption, uses Content Crew, and does not run the keyword engine or write a second brief.

## Database

`supabase/tests/check_grants.sql` passed on Postgres 16:

- the direct piece had no keyword row, and a keyword insert for that piece raised
- two adaptations shared one source id
- `draftly_agent` could set status on its own piece
- the same role, with `app.owner_id` set to the owner of two workspaces, updated no row in the other workspace
- `DELETE` raised `insufficient_privilege`

## Not proven

This walkthrough did not generate the Persian email, the product page, or the three posts. It proves the contract forbids the expensive stages. It does not prove the prose.
