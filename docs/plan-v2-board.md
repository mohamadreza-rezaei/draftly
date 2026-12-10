---
name: Draftly v2 scope
overview: Version 2 is a bilingual Next.js board cloned from the Nitro starter. It only reads the local draftly database. Supabase and Vercel stay a later move.
todos:
  - id: clone-nitro
    content: Copy /var/www/nitro/nextjs to /var/www/draftly-ui without node_modules, git history, or secrets, and keep fa/en next-intl.
    status: pending
  - id: board-screens
    content: Replace the marketing pages with a read-only Draftly board (workspace, pieces, text, plan, calendar, log) on the local Postgres database. No login gate.
    status: pending
  - id: no-secrets
    content: Do not move the database to Supabase or deploy to Vercel in this version. Do not store a database password in Looply.
    status: pending
isProject: false
---

# Draftly version 2

Version 1 is the agent. Version 2 is how you look at what that agent stored, without typing SQL and without putting a database password in Looply.

## What you are using on port 5050

[http://127.0.0.1:5050](http://127.0.0.1:5050) is **DbGate**, from [AI Lab Pro](file:///var/www/ai-lab-pro/README.md). Login is `admin` and `DBGATE_PASSWORD`. It can attach any Postgres database on that server, including `draftly`, and show raw tables. It is a database admin tool, not the content dashboard in the spec. pgAdmin used to sit on that port. It was replaced. The old volume is unused.

Draftly’s data is already in database `draftly` on the same Postgres. Tables that matter: `workspaces`, `pieces`, `source_documents`, `adaptations`, `keywords_raw`, `topic_clusters`, `content_plan`, `calendar_slots`, `approvals`, `agent_events`.

## What the spec asked for, and what v1 left out

The spoken spec is [docs/content-creator-agent-spec.md](docs/content-creator-agent-spec.md). The v1 decision is [docs/draftly_content_agent_57053bb0.plan.md](docs/draftly_content_agent_57053bb0.plan.md).

The spec’s front end, in the section «آنچه کاربر باید در فرانت ببیند», is an overview of:

- topics already requested, and which ones became a piece
- platform, content type, and status
- keywords, clusters, and the content plan
- the calendar
- what was published
- the agent log (what was drafted, approved, or handed back)

The spec then put that panel inside Looply: Google or email login, a user profile, and a section named something like automatic content generation. Each customer would paste their own database connection before the panel loads. The spec itself calls that a security problem, and rejects a Mac/Windows/Linux mini-app as too expensive. It also says this is agent-as-a-service, not hosted multi-tenant software.

The v1 plan agreed with that last point and cut the panel:

- No Looply page, no Google button, no stored customer database password or service-role key.
- Visibility in v1 is the chat plus the database. A later UI may read the customer’s own project with that project’s auth and row security. Looply may link to it. Looply must not hold the secret.
- Also left out: WordPress and social auto-publish, moving the old n8n pipeline, cloning the long skill list (Hormozi, ads, YouTube packs, and the rest), and selling hosted software.

Those cuts are why v1 can draft and store rows, and why you still open DbGate to see them.

```mermaid
flowchart LR
  owner[Owner in chat]
  agent[Draftly agent]
  db[(Postgres database draftly)]
  dbgate[DbGate on port 5050]
  board[v2 Draftly board]
  owner --> agent
  agent --> db
  dbgate --> db
  board --> db
```

## What version 2 should be

A separate UI project cloned from the Nitro starter at `/var/www/nitro/nextjs`, copied to `/var/www/draftly-ui`. The agent repo stays Markdown, SQL, and `scripts/db.sh`. The new app is the screen. It does not ask for a login. It reads database `draftly` on the local Postgres container and does not write rows.

The starter already has the shell to keep: Next.js 16, React 19, TypeScript, Tailwind CSS 4, Radix UI, next-intl, Vazirmatn for Persian and Inter for English. Locales are `fa` (default, RTL) and `en`, both with a prefix (`/fa`, `/en`), from `src/i18n/config.ts`. Every visible string goes in both `src/i18n/messages/fa.json` and `en.json`. Chart.js is not in that `package.json`. Counts stay cards. A chart library is added only if a chart earns a place.

Copy excludes `node_modules`, the Nitro git history, and any `.env`. The template’s login page stays in the tree and gates nothing. Marketing pages (home, about, contact) become the board. Cloudflare deploy scripts in the starter are unused.

Screens, matching the spec’s overview:

- Workspace: site URL, when the profile was fetched, voice and profile fields that are filled.
- Pieces: lane, platform, type, topic, status, published URL.
- Text: the source body and, for a social pack, each adaptation.
- SEO: keywords, clusters, and content-plan rows. Search volume stays empty. That is a rule, not a missing screen.
- Calendar: slots, when any exist. The calendar playbook still runs only when you ask for a schedule.
- Log: `agent_events` and `approvals`.

The board does not edit approved text, does not delete rows, and does not publish. Those stay with the agent and your own approval in chat.

Server-only queries use a gitignored `DRAFTLY_DATABASE_URL`. The browser never sees it. Dev server: `http://127.0.0.1:3018`, so it does not take Nitro’s port 3010 or DbGate’s port 5050.

DbGate stays for raw SQL.

## Later, not this version

If the board looks right, the next move is the one you described: point the agent at your Supabase project, deploy this Next app on Vercel, and give Vercel the Supabase connection. This version does not do that move. It only proves the UI against the local database.

## What stays out of version 2

- Looply login, Google button, and a form that saves someone else’s database URL.
- A required login on the local board.
- Supabase and Vercel for this slice.
- A desktop app.
- A live WordPress, Shopify, Webflow, Ghost, or social connector.
- Vendoring the rest of the skill URLs.
- Invented search volume, a new crawl of a fresh profile, or an n8n runtime.
- Hosted multi-tenant software.

## After the board

Only if you ask, in this order:

- Ask the agent for a calendar and show those slots on the board.
- One connector that creates a draft after you approve that exact text in chat.
- Write one real fixture result into [evals/RESULTS.md](evals/RESULTS.md). That file still records the contract walkthrough, not a generated draft.
