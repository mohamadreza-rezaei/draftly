---
name: Draftly content agent
overview: "Build Draftly as a private agent-as-a-service: a portable content agent whose workflow is split by job type so SEO research, social fan-out, and one-off writing do not all run on every request. v1 is the agent contract plus a customer-owned Supabase schema. The Looply dashboard that would store other people’s database passwords is a later plan."
todos:
  - id: contract
    content: Create private Draftly repo and agent contract (lanes, approval, write rules) plus three eval fixtures
    status: completed
  - id: schema
    content: Add Supabase migration adapted from PGP with RLS and append-only agent grants, and test the forbidden writes
    status: completed
  - id: playbooks
    content: Write direct, SEO, social, and calendar playbooks with stage limits and Content Crew / PGP reuse
    status: completed
  - id: walkthrough
    content: Walk the three fixtures against the contract and record results
    status: completed
isProject: false
---

# Draftly Content Agent

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** A private agent the owner can run in Cursor, Claude, Codex, or a personal bot, that produces any text deliverable from a saved brand profile, and only runs SEO or social machinery when that deliverable needs it.

**Architecture:** The agent is the interface and the judgment (which lane, which skills, when to ask, when to stop). Durable steps stay a checklist with typed records, not an open tool loop and not a new n8n product. Brand profile, plans, drafts, and the activity log live in the customer’s own Supabase. Publishing stays human-approved; if no connector exists, the agent returns the artifact.

**Tech Stack:** Markdown agent brain (same shape as [templates/agent](file:///var/www/personal-ai-agents/templates/agent)), SQL schema adapted from [db/001_schema.sql](file:///var/www/ai-lab-pro/n8n/workflows/post-generation/db/001_schema.sql), existing skills (Persian writing, humanizer, stop-slop, Content Crew). No new app server in v1.

**Spec:** [/var/www/content-creator-agent-prompt.md](/var/www/content-creator-agent-prompt.md)

**Proposed name:** Draftly, repo slug `draftly`, folder `/var/www/draftly`, private GitHub `mohamadreza-rezaei/draftly`. Confirming this plan confirms the name. It is not Texter (that name is already the Looply demo in the PGP folder).

## What is wrong with the linear workflow

The brief runs one sequence for every job: topic, platform, type, site profile, keywords, skill shopping, calendar, write, publish. That sequence is correct for an SEO article. It is the wrong default for an email, a letter, a proposal, or a caption.

That is also why Looply v1 copy failed in front of the SEO reviewer. A general model wrote product and blog text with no saved voice, no real keyword plan, and no separate quality pass, so headings, topics, and tone were whatever the model felt like.

Running Module A and Module B from [post-generation](file:///var/www/ai-lab-pro/n8n/workflows/post-generation) on every request would repeat the crawl, the keyword map, and the content plan. Those modules are expensive and they are website-SEO specific. PGP’s own README already says the publisher must not be an autonomous agent and the coordinator must not be a model.

## Workflow to implement

```mermaid
flowchart TD
  intake[Intake topic and ask]
  lane{Lane}
  intake --> lane
  lane -->|direct| voice[Load cached voice or ask three facts]
  lane -->|seo| profile[Use cached site profile]
  lane -->|social| facts[One source brief]
  profile --> stale{Plan missing or stale}
  stale -->|yes| keywords[Keyword plan once]
  stale -->|no| brief[Content brief]
  keywords --> brief
  voice --> draft[Draft]
  facts --> adapt[Platform adaptations]
  brief --> draft
  draft --> check[Separate quality pass]
  adapt --> check
  check --> show[Show exact draft]
  show --> human{Human approves}
  human -->|yes and connector exists| publish[Draft publish then log]
  human -->|yes and no connector| handback[Return the artifact]
```

Three lanes. The agent picks one and says which one it picked.

- **Direct.** Email, letter, proposal, one caption, one-off post. Load voice if it exists. Otherwise ask at most three questions (who it is for, what must be true, what the reader should do). No crawl, no keywords, no calendar. One draft, one humanize pass.
- **SEO.** Blog, product page, landing page on a site. Reuse the cached site profile from Module A. Run the keyword, cluster, and content-plan work from Module B only when that workspace has no plan, or the owner says the plan is stale. Then brief, draft, a separate quality score, at most one revision. Images only for a long article, and only after the text passes, one image per heading section the way Module C does.
- **Social pack.** The owner names “social” or several networks, or does not name a platform and wants the idea spread. Build one source brief (facts, angle, claims). Adapt from that brief with [Content Crew](file:///var/www/content-crew/skills/multi-brand-content-pipeline/SKILL.md). Do not run the keyword engine once per network. A website article in the same pack is an extra SEO piece, not a reason to re-research the social posts.

Content calendar is not a stage on the way to a single piece. It is a separate job the owner asks for. It reads the existing plan, or a list of topics they name, and writes dated slots. A one-off email never waits on a calendar.

Topic is saved once per workspace and reused. The owner can override it per request. Platform and content type are asked only when the lane is ambiguous. Defaults: product page is commercial, article is informational, email is direct. One confirmation question, not a form.

## Cost and performance

- A caption or email stays at two model calls (draft, then humanize). It must not crawl a site or build a keyword map.
- A social pack is one research brief plus short adaptations. It is not seven full articles.
- An SEO article reuses the stored profile and plan. Keyword research is a rare job, not a per-post job. Treat model-invented search volume as unknown, the same rule as the PGP README. Do not port the Scrape.do crawl or the LiteLLM volume guess.
- Quality is one separate pass plus at most one rewrite. No loop until the score “feels” high.
- Skills are loaded by lane, a few files, not the whole GitHub list.
- The agent reads the database before it generates. If a profile, plan, or source brief already exists for this topic, it uses that.

## Skills

Use these. Do not clone the rest of the list into the repo.

- Persian text: local `persian-writing` skill. Required whenever the output language is Persian.
- Human pass: `humanizer`, then `stop-slop` as the anti-AI-footprint check. The brief’s “Anti-SEO” means this footprint check, not a refusal to do SEO.
- Social: Content Crew only. It is already tuned for LinkedIn, X drafts, captions, and approval. Do not also load the other LinkedIn and Instagram skill repos in v1.
- SEO lane only: patterns already written in `module-pgp-b.prompt.md` and `module-pgp-c.prompt.md` (market keywords, clusters, brief, article, separate quality score). Add `marketingskills` and `claude-seo` as references when an on-page article needs them. Skip `geo-seo-claude`, `seo-agent`, and `web-quality-skills` until a measured gap shows up.
- Leave out of v1: Hormozi, ads, ADHD, Agent Reach, YouTube automation packs. YouTube and Instagram get a caption or script from the source brief. Video production stays with the existing Video Creator and Video Editor agents.

## What v1 ships

A new private repo, not a new agent inside [personal-ai-agents](file:///var/www/personal-ai-agents). That repo is the personal brain export. Draftly can later be installed the same way (`AGENTS.md` as the entry, skills beside it).

Identity files follow the personal-agent contract: one mission, Persian by default, Asia/Tehran, no send or post without the owner’s own words, no secrets in git. AI Arsenal Bot’s operating contract in [AGENTS.md](file:///var/www/personal-ai-agents/agents/ai-arsenal-bot/AGENTS.md) is the tone model: research, then writer, then humanizer, then a publisher only after approval.

Database, on the customer’s Supabase, adapted from the PGP tables:

- `workspaces` — brand, site URL, voice, audience, cached profile, when the profile was fetched
- `pieces` — one job: lane, platform, content type, topic, status
- `source_documents` — the canonical brief or article
- `adaptations` — platform versions derived from one source
- `keywords_raw`, `topic_clusters`, `content_plan` — SEO lane only, same columns that matter from PGP
- `calendar_slots` — only when a calendar was requested
- `approvals` and `agent_events` — append-only log of what was drafted, approved, or handed back

Write rules, written into the agent contract: insert new rows; update status and publish fields only on the row created in this run; never delete; never edit the body of an approved piece (a change is a new version). Row Level Security so each login sees only its own workspace. The agent uses a key that cannot drop tables or read other owners.

## Dashboard decision

Do not add a Looply admin page in this plan, and do not store a customer’s database password or service-role key in Looply. That is the security problem in the brief, and a desktop app per OS does not fix it.

v1 visibility is the database itself plus the chat: the agent shows the draft before anything is sent. A later plan can add a small read-only UI that signs into that same Supabase project with Supabase Auth and RLS, so the browser talks to the customer’s project directly. Looply may link to it. Looply must not hold the database secret.

## Global constraints

- New repo is private until the owner says otherwise.
- Human approval before any external publish. No connector means return the text.
- Persian output uses the Persian-writing skill. No line of Persian social copy starts with a Latin word, URL, hashtag, or emoji (Content Crew rule).
- No invented metrics, anecdotes, or search volumes.
- Do not port n8n as the runtime. Read the PGP prompts and schema; leave the JSON workflows in place.
- Do not install AI Arsenal catalog items. The public MCP is read-only discovery, used only if a skill gap appears during implementation.

## Review focus

- An email request must not create keyword or calendar rows.
- A second social network in the same pack must reuse the source brief, not start a new keyword run.
- A repeated SEO request with a fresh profile must not crawl again.
- An unapproved draft must not flip a publish status.
- An agent write must not update a different workspace’s rows.

## Tasks

### Task 1: Repo and agent contract

**Files:** Create `/var/www/draftly` with `AGENTS.md`, `IDENTITY.md`, `SOUL.md`, `TOOLS.md`, `README.md`, and a pointer to Content Crew plus the local Persian, humanizer, and stop-slop skills.

**Interfaces:** Produces the mission text, the three lanes, the approval rule, and the database write rule in `AGENTS.md`.

- [ ] Write the contract so a cold agent can choose a lane, refuse to publish unapproved work, and refuse to rewrite approved bodies.
- [ ] Add three fixture requests in `evals/`: one Persian email, one product-page SEO job, one “turn this note into LinkedIn, X, and a caption” pack. Each fixture states the lane and which stages are forbidden.
- [ ] Init git. Do not push until the owner confirms the GitHub name.

### Task 2: Schema

**Files:** Create `/var/www/draftly/supabase/migrations/0001_init.sql` and `supabase/seed.sql` with one workspace and no content.

**Interfaces:** Table and column names listed above. `pieces.lane` is `direct`, `seo`, or `social`. `pieces.status` is `draft`, `needs_revision`, `awaiting_approval`, `approved`, `handed_back`, `published`.

- [ ] Write SQL tests or a small script that applies the migration to a local database and asserts: email fixture inserts no `keywords_raw` row; a second adaptation shares one `source_documents` id; update of another workspace’s row fails under RLS; delete is not granted to the agent role.
- [ ] Apply and run that check.

### Task 3: Lane playbooks

**Files:** Create `playbooks/direct.md`, `playbooks/seo.md`, `playbooks/social.md`, `playbooks/calendar.md`.

**Interfaces:** Each playbook lists inputs, model stages, stored tables, and the stop condition. SEO playbook cites the PGP brief and quality fields (`overall_quality_score`, `passed_quality_check`, `quality_issues`) without copying the n8n graph.

- [ ] Direct playbook: max two generation calls, max three questions.
- [ ] SEO playbook: profile cache first; keyword plan only if missing or the owner marks it stale; one quality pass; one revision; images after text.
- [ ] Social playbook: one source brief, then Content Crew adaptations, approval in plain text.
- [ ] Calendar playbook: optional, never a blocker for the other three.

### Task 4: Walkthrough, not a product UI

- [ ] Run the three fixtures against the contract by hand in chat (no live publish, no customer keys). Record pass or fail in `evals/RESULTS.md`.
- [ ] Fix only contract or playbook gaps the walkthrough finds.

## Out of scope

- Looply login, Google button, and admin panel at [looply/mainweb](file:///var/www/looply/mainweb)
- Moving PGP off n8n, Temporal, or LangGraph
- WordPress or social auto-publish
- Cloning the long skill list
- Selling hosted multi-tenant software

## Execution handoff

After you confirm the plan, implementation should be native in this session: four tasks, shared names, and a mistake is a bad contract rather than a production outage. Subagent-driven review is optional at the end on the contract and the SQL grants.