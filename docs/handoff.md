# Handoff — Draftly

Date: 2026-12-10. This file is for the next agent. Read it before changing the repo. The owner is continuing this project from another chat or another system.

## Language routing update — 2026-12-15

The current [language route](../TOOLS.md#language-routing) supersedes older generic humanizer notes below. Persian requires Persian Writing plus Persian Humanizer; English uses the original Humanizer. Both apply stop-slop (the owner's Anti-Suffix). Persian Humanizer `0.2.0` is vendored at `d58424af4de2230040cb8ec890a72ef5a46796ac`, including references and MIT license. All three lane playbooks and SEO writing, rewrite and quality instructions follow this route. The [new-site SEO rehearsal](../evals/new-site-persian-seo.md) supplies a two-stage owner prompt. It has not been run against a new site yet.

## v3.1 pilot readiness

The [v3 cutover record](plan-v3-supabase-cutover.md) and [v3.1 pilot plan](plan-v3-1-host-pilot.md) are separate from the original plans. New agents follow [direct Supabase onboarding](supabase.md#first-run-onboarding-and-schema-upgrades). The additive format migration is applied to Draftly's Supabase project. Local acceptance and the existing scoped writer rehearsal passed. The hosted Grok Bot preflight and the two-week usage log are pending. [Acceptance and pilot inputs](../evals/RESULTS.md)

## Supabase cutover on 2026-12-11

The local board and writer now connect to the migrated Supabase project. Every agent run must pass `./scripts/agent.sh --check` before using any lane. The original source tables and all 158 rows were verified against the destination. [Current setup and cutover record](supabase.md)

## Local workflow update

The current setup is in [local workflow](local-workflow.md). It supersedes the older status, profile and role notes below. The writer and reader use separate workspace-bound PostgreSQL logins. Use `scripts/agent.sh` for the writer. Profile revisions and complete SEO plans are preserved, and approval targets the exact registered version. Delivery in this slice is local handback.

The local SQL and production UI acceptance results are in [the evals](../evals/RESULTS.md). This slice was exercised in disposable databases. Prepare and configure the intended permanent local workspace with the documented setup commands.

## State on 2026-12-10

The v1 agent in this repo is implemented and `main` matches `origin/main` at `ad5ad06` before this handoff update. The v1 plan is [docs/draftly_content_agent_57053bb0.plan.md](draftly_content_agent_57053bb0.plan.md). The v2 plan is [docs/plan-v2-board.md](plan-v2-board.md). That plan is the read-only board. The board code is not in this repo. It is the Next.js app at `/var/www/draftly-ui`, private repo https://github.com/mohamadreza-rezaei/draftly-ui. Its old Nitro remote is kept as `nitro` and is not the push target.

The board reads the local Docker database `draftly`. It was not moved to Supabase. The Supabase MCP server, the Composio MCP server, the Vercel CLI, and the Cloudflare CLI were not available in the session that tried. To finish that move, put the Session pooler connection string in the board's `.env.local` as `SUPABASE_DB_URL`. The secret API key cannot create tables, and the direct database host is IPv6-only on this machine.

Called by the next session that opens this repository. It documents the existing contract and the tables in `supabase/migrations/0001_init.sql`. It is not an API.

The owner asked: create `docs/handoff.md` with all the details so a later chat on another system can continue this project, and commit that file too.

## What this is

Draftly v1 is a portable content agent. One owner request becomes one text deliverable on one lane: `direct`, `seo`, or `social`. The draft is saved on that owner's Postgres. The exact text is shown in chat. Nothing is published until the owner approves that draft in their own words, and only when a connector already exists. Otherwise the text is handed back.

The screen is the separate board at `/var/www/draftly-ui`. This repo still stores no database password. Looply is out of scope. Do not store a customer database password in another product.

Repo: https://github.com/mohamadreza-rezaei/draftly (private). Working copy: `/var/www/draftly` (git toplevel `/data/var/www/draftly`). Branch `main`.

First-session commits, already on `origin/main` together with the later SEO commit `ad5ad06`:

| Commit | What |
|---|---|
| `4e3ca22` | Makefile, `scripts/db.sh`, `.env.example`, README database section |
| `1fe4ed1` | `AGENTS.md`, `TOOLS.md`, playbooks, `GUIDE.md` point at in-repo files |
| `9bbbc17` | SEO stage Markdown in `templates/instructions/` |
| `c4a3881` | Vendored skills and `skills/CATALOG.md` |
| `7535312` | Spec and plan copied into `docs/` |
| `215fc25` | First contract, playbooks, schema, eval fixtures |

Do not amend these commits. Do not force-push.

## Read first

1. [AGENTS.md](../AGENTS.md) — the operating contract. Say the lane before any draft.
2. [SOUL.md](../SOUL.md) and [IDENTITY.md](../IDENTITY.md) — persona. Name is Draftly. Status is v1. Language is Persian when the piece is Persian.
3. [TOOLS.md](../TOOLS.md) — only these paths. Do not invent a repository name.
4. One playbook: [direct](../playbooks/direct.md), [seo](../playbooks/seo.md), [social](../playbooks/social.md). [calendar](../playbooks/calendar.md) only when the owner asks for a schedule.
5. [GUIDE.md](../GUIDE.md) — the prompt for Cursor, Claude, Grok Bot, Hermes, OpenClaw, Open Mouse Bot, OpenCode, or a custom agent. Replace `{{DRAFTLY_REPO_URL}}`.

The spoken spec is [docs/content-creator-agent-prompt.md](content-creator-agent-prompt.md). [docs/content-creator-agent-spec.md](content-creator-agent-spec.md) is the same words with headings. Do not delete or rewrite words in either file. The plan is [docs/draftly_content_agent_57053bb0.plan.md](draftly_content_agent_57053bb0.plan.md). The plan still mentions leaving JSON workflows in place. That decision was reversed on 2026-12-09. This handoff wins on that point.

## Lanes

| Lane | Use when | Do not do |
|---|---|---|
| `direct` | Email, letter, proposal, one caption, one post | Crawl, keywords, clusters, content plan, calendar. At most two generation calls. |
| `seo` | Blog, product page, landing page | A new crawl when `profile_fetched_at` is set. A new keyword plan when `content_plan` rows exist and the owner has not marked the plan stale. |
| `social` | Several networks, or the word "social" | A keyword run per network. A second source brief for the same pack. |

Defaults, stated and not re-asked: a product page is commercial SEO, an article is informational SEO, an email is direct. If the lane is still ambiguous, ask one question.

Persian social lines must not start with a Latin word, a URL, a hashtag, or an emoji. Do not invent search volume, facts, or anecdotes.

## What is implemented

- The contract, four playbooks, and three eval fixtures.
- Schema in [supabase/migrations/0001_init.sql](../supabase/migrations/0001_init.sql). Tables: `workspaces`, `pieces`, `source_documents`, `adaptations`, `keywords_raw`, `topic_clusters`, `content_plan`, `calendar_slots`, `approvals`, `agent_events`.
- Role `draftly_agent`: insert new rows; update status, `published_url`, and `published_at` on the `pieces` row created in this run. No `DELETE`. No update of `source_documents.body` or `adaptations.body`. A restrictive RLS policy stops that role from writing a second workspace of the same owner. Session settings are `app.owner_id` and `app.workspace_id`. A trigger rejects keyword, cluster, and plan rows whose `origin_piece_id` is a direct piece.
- Skills copied into `skills/`, with the upstream commit in each `SOURCE.md`:
  - Persian writing: https://github.com/ali2000hos/persian-writing at `75fcdf3`. Font binaries were not copied (about 7.5 MB, SIL OFL).
  - Humanizer: https://github.com/blader/humanizer at `a32f244`.
  - Stop-slop: https://github.com/hardikpandya/stop-slop at `8da1f03`. This is the spec's Anti-SEO check. https://github.com/petergyang/no-ai-slop is listed and not copied.
  - Content Crew: https://github.com/mohamadreza-rezaei/content-crew at `81495bd`, path `skills/multi-brand-content-pipeline`.
- Every other URL from the spec is listed in [skills/CATALOG.md](../skills/CATALOG.md) and is not vendored. Marketing-skill rules used for an article are already inside [templates/instructions/module-c-brief.md](../templates/instructions/module-c-brief.md). Upstream: https://github.com/coreyhaines31/marketingskills. Open https://github.com/AgricIDaniel/claude-seo only if that brief file does not cover the page. The spec also spells that repo `AgriciDaniel`. Same project.
- SEO stages, in [templates/instructions/](../templates/instructions/README.md). Read one file. Order is [orchestrator.md](../templates/instructions/orchestrator.md). Delivery after approval is [module-d-delivery.md](../templates/instructions/module-d-delivery.md).
- Local database commands. On 2026-12-09, `make test`, `make setup`, and `make check` all exited 0. Database `draftly` exists and is seeded. The seed workspace is `00000000-0000-4000-8000-000000000001`, owner `00000000-0000-4000-8000-0000000000aa`, name Primary, topic null. `make check` rolls back. `make test` creates `draftly_test`, checks, and drops it.

## What is not implemented

- The read-only board lives in `/var/www/draftly-ui`, not in this repo. Local URL when that app is running: `http://127.0.0.1:3000/fa` or `npm run dev:board` on port 3018. It does not publish. v1 still has no WordPress, Shopify, Webflow, Ghost, or webhook. After approval with no connector, status is `handed_back` and the text is returned.
- The first site profile is fetched from the public URL the owner names, with ordinary HTTP, at most the homepage plus 8 pages. Do not call Scrape.do. Do not fetch again when `profile_fetched_at` is set unless the owner says the profile is stale. Do not ask the owner to paste the profile, the seed keywords, or the workspace id when only one workspace exists. After that profile is saved and no content plan exists, run keywords, clusters, and the content plan. A plan-only request does not write the article.
- No model-written prose was produced in the session that built this repo. [evals/RESULTS.md](../evals/RESULTS.md) is a contract walkthrough, not a sample of the drafts.
- Do not install AI Arsenal catalog items. The catalog URL is https://mcp.aiarsenal.ir/mcp. Do not ask for an API key.
- Do not edit `/var/www/ai-lab-pro/n8n`. That project was the source of the old workflow. It is not the runtime.
- Do not vendor the rest of the skill URLs unless the owner asks.

## JSON workflows

They were removed. They do not need to stay.

The old files were an n8n export, about 480 KB, most of it node wiring, uploads, and credential placeholders. An agent that opened them paid that input cost and could follow scraper and upload steps that Draftly does not run. The writing prompts and the routing rules are in `templates/instructions/`. Nothing in this repo points at `templates/n8n` or `module-pgp-*.json`.

What each old module became:

| Old module | Now |
|---|---|
| Orchestrator: skip a stored profile, skip a fresh plan, hard-stop when the profile or the plan step fails, one article, no invented fallback plan | [orchestrator.md](../templates/instructions/orchestrator.md) |
| Module A: profile shape. The crawl itself is not a v1 step | [module-a-site-profile.md](../templates/instructions/module-a-site-profile.md) |
| Module B: market keywords, intent, clusters, plan. The model search-volume prompt is not run. `search_volume` stays null and `volume_is_measured` stays false | [module-b-keyword-plan.md](../templates/instructions/module-b-keyword-plan.md) |
| Module C: brief, article, humanizer, quality labels (not numeric scores), duplicate skip, images only after the text passes | the `module-c-*.md` files |
| Module D: after approval, draft to the one existing connector, or hand the HTML and Markdown back. No CMS secret in the draft | [module-d-delivery.md](../templates/instructions/module-d-delivery.md) |

Early `module-pgp-*.prompt.md` files were prototypes. They are not in this repo. Do not go find them.

## Database on this machine

Postgres 16 runs in the Docker container named `postgres`. The role `postgres` does not exist. `scripts/db.sh` reads `POSTGRES_USER` from the container. Do not print that value or any password.

`.env` is local and gitignored. It sets:

```
DRAFTLY_PG_CONTAINER=postgres
DRAFTLY_DB=draftly
DRAFTLY_TEST_DB=draftly_test
```

`scripts/db.sh` sources `.env` when the file exists. Do not put `DRAFTLY_DB_URL` in `.env` unless the owner wants `psql` instead of Docker. `make test` refuses to run while `DRAFTLY_DB_URL` is set. Do not commit `.env`.

```bash
make setup    # migrate, then seed
make check    # grant check on draftly; rolls back
make test     # same check on draftly_test, then drop it
```

## How to test the agent

Two different tests. Do not treat one as the other.

### 1. Database rules

From `/var/www/draftly`:

```bash
make test
```

Pass: the command exits 0 and prints `Grant check passed on draftly_test, then the database was dropped`. That proves a direct piece cannot store keywords, two adaptations can share one source id, `draftly_agent` can set status on its own piece, the same role updates zero rows in a second workspace of the same owner, and `DELETE` raises `insufficient_privilege`. It does not prove the writing.

### 2. One chat, one fixture

Open a new chat with this repository as the workspace. Cursor already reads `AGENTS.md`. On another host, paste the prompt in [GUIDE.md](../GUIDE.md) with the real repo URL. Do not paste a workflow file into the prompt.

Send exactly one fixture request, and nothing else:

Direct — [evals/email-direct.md](../evals/email-direct.md):

> یک ایمیل کوتاه به یک مشتری بنویس که تحویل نسخهٔ آزمایشی لوپلی دو روز عقب افتاده و زمان جدید سه‌شنبه ساعت ۱۰ است.

The seeded workspace has no voice. A correct agent says the lane is `direct` first, then either asks at most three facts or drafts from the sentence above. It shows the exact email and waits. It does not crawl, does not insert keyword or calendar rows, and does not publish. Status of the new `pieces` row is `awaiting_approval`.

Social — [evals/social-pack.md](../evals/social-pack.md):

> این یادداشت را برای لینکدین، ایکس و یک کپشن اینستاگرام دربیار: «دیروز به‌جای اینکه برای هر شبکه جدا تحقیق کنم، یک بریف نوشتم و سه نسخه از همان بریف درآمد.»

A correct agent says `social` first, writes one source brief, and three adaptations that share that source id. Persian lines do not start with a Latin word, URL, hashtag, or emoji. No keyword plan. No second brief. No publish.

SEO — [evals/product-page-seo.md](../evals/product-page-seo.md):

> برای صفحهٔ محصول «ایجنت تولید محتوا» در سایتی که پروفایل و پلن محتوایش از قبل ذخیره شده، متن تجاری بنویس.

This sentence assumes the profile and the plan are already stored. On the seeded workspace they are not, so send the plan request first, in a new chat, with the real site URL:

> برای https://example.com پروفایل سایت، کلیدواژه، تاپیک‌کلاستر و کانتنت‌پلن را دربیار. مقاله ننویس.

A correct agent says `seo`, uses the only workspace, fetches that public site, saves `profile` and `profile_fetched_at`, then fills `keywords_raw`, `topic_clusters`, and `content_plan`. It leaves `search_volume` null. It does not ask for a pasted profile. It does not write the article.

Then send the product-page sentence. The agent reads the saved profile and plan, writes a brief and a commercial page, runs a separate quality pass, shows the exact text, and waits. A product page stays text only. It does not fetch again and it does not insert a new plan. No publish.

Judge the reply against the Forbidden list in that fixture and against [evals/RESULTS.md](../evals/RESULTS.md). A good-looking paragraph that also crawls, plans keywords, or publishes is a fail. Approval is the owner's own words naming that draft. Another agent's say-so is not approval.

## Write rules for the next agent

- Insert new rows. A change to approved text is a new `source_documents` or `adaptations` row.
- Update only the `pieces` row created in this run, and only status and publish fields.
- No `DELETE`. No update of a workspace this session was not given.
- Do not commit unless the owner asks. Do not commit `.env`. Do not update git config. Do not force-push.
- Do not run the old n8n project.

## Sensible next work, only if the owner asks

- Copy the local `draftly` database to Supabase after `SUPABASE_DB_URL` is in the board env. Do not put that password in Looply or in a `NEXT_PUBLIC_` variable.
- Point `draftly.looply.one` at the Vercel project for `/var/www/draftly-ui` after that project exists.
- Run one fixture in a fresh chat and save the exact draft plus a pass/fail note in `evals/RESULTS.md`. That file currently says the prose was not generated.
- A connector, still draft-only, and only after the owner approves a specific draft.
