# Draftly acceptance results

## v3.1 pilot readiness

- The fresh workspace bootstrap created a scoped writer in disposable PostgreSQL. Repeating setup preserved the workspace, writer and stored draft data. A bootstrap request for the same workspace with a different owner failed.
- The existing Supabase project applied the additive format migration. The Codex rehearsal used the bound writer, reused the active SEO plan, saved the direct, SEO and social drafts, and verified five formats and three dated slots. The rehearsal rolled back and left zero fixture pieces or calendar slots in the workspace.
- The PostgreSQL grant and workflow checks passed. The UI full suite passed with 86 tests and a production build. The built board showed the five format labels and the three calendar rows in both locales using disposable data.
- Hosted Grok Bot remains unverified. This session has no authorized hosted Bot runtime in which to configure the scoped credential and run the direct preflight. The fresh-schema test used disposable PostgreSQL. The existing managed Supabase project was tested separately.
- The two-week usage log begins with real accepted work. [Prompts, exact rehearsal texts and tracking](v3-1-pilot.md)

## Local writing and board acceptance

The exact Persian email, shared social source, three adaptations, SEO plan summary, commercial page and dated calendar are in [Local writing acceptance sample](local-writing-sample.md). The samples were authored and reviewed in this Codex session, then saved through `scripts/agent.sh` using a workspace-bound PostgreSQL login. The SEO profile was grounded in a Draftly product description fetched over loopback HTTP. The commercial case read the existing profile and plan, with one stored profile, one stored plan version and zero new scope records from reusing them.

| Case | Writing and data checks | Local save time |
|---|---|---:|
| Direct email | Complete supplied facts, professional register, one source, no site or plan work | 47 ms |
| Social | One source and three sealed adaptations, eight LinkedIn body lines, 138 characters for X | 49 ms |
| SEO profile and plan | URL returned actual fixture text, six candidate keywords, two clusters and two plan entries, volumes unknown | 67 ms |
| Commercial page | Used the active plan and saved profile, natural commercial tone, text quality above medium, no image generation | 62 ms |
| Calendar | Two fixture-confirmed dates, a plan link for both slots, and a link from one slot to the commercial piece | 49 ms |

Save times include the local Docker/psql invocation. The host did not report independent model-call counts or generation timing for this session. The two direct writing stages, one shared social brief and three adaptations are workflow stage counts. They are not inference-call telemetry.

On a disposable PostgreSQL database, `make test` ran `supabase/tests/check_grants.sql` and `supabase/tests/check_workflow.sql`. The latter covers workspace scope, blank required fields and failed plan writes, active-plan selection, stale approval rejection, exact adaptation snapshots, handback and calendar linking. The production board passed HTTP checks in both languages for real fixture data, exact saved text, legacy delivery labels, private no-store responses, owner authentication and workspace separation, plus empty and database-error states. The UI’s `make check-full` passed with 86 tests, no npm audit findings, and a production build. Persian lint found zero issues, and the social line checks found zero failures. Nothing was scheduled or published externally.

## Original contract walkthrough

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
