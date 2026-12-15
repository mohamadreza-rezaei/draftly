# Draftly

A portable content agent. It picks one lane per request so a caption does not run a site crawl, and a social pack does not rebuild a keyword plan per network.

The agent runs in the owner’s host and requires a connected Supabase project. The separate Draftly board uses a scoped read-only login.

## Use

Point the host agent at this folder and at [AGENTS.md](AGENTS.md). The public prompt is in [GUIDE.md](GUIDE.md). [TOOLS.md](TOOLS.md) names the paths. [skills/CATALOG.md](skills/CATALOG.md) has the upstream URL for every skill in the spec. A later session should read [docs/handoff.md](docs/handoff.md) before changing the repo.

| Lane | Playbook |
|---|---|
| Email, letter, proposal, one caption | [playbooks/direct.md](playbooks/direct.md) |
| Blog, product page, landing page | [playbooks/seo.md](playbooks/seo.md) |
| Several networks from one idea | [playbooks/social.md](playbooks/social.md) |
| A schedule, only when asked | [playbooks/calendar.md](playbooks/calendar.md) |

## Database

Follow [Supabase setup](docs/supabase.md) and run `./scripts/agent.sh --check` before the first content request.

The local PostgreSQL container remains available as a migration source and for disposable tests. These commands target that container unless an administrator URL is configured:

```bash
make setup    # create database draftly, apply migrations, seed
make check    # grant check; its own rows roll back
make test     # same check on a throwaway database, then drop it
```

`make help` lists the targets. [scripts/db.sh](scripts/db.sh) is what they call. Set `DRAFTLY_DB_URL` to use `psql` instead of Docker. The variable names are in [.env.example](.env.example).

## What is inside

- [templates/instructions/](templates/instructions/README.md) is what an agent reads for an SEO piece, one stage at a time.
- [GUIDE.md](GUIDE.md) is the prompt for Cursor, Claude, Grok Bot, Hermes, OpenClaw, OpenCode, or a custom agent.
- [skills/multi-brand-content-pipeline/](skills/multi-brand-content-pipeline/SKILL.md) is Content Crew for a social pack.
- Persian uses [Persian Writing](skills/persian-writing/SKILL.md) and [Persian Humanizer](skills/persian-humanizer/SKILL.md); English uses the original [Humanizer](skills/humanizer/SKILL.md). Both finish with [stop-slop](skills/stop-slop/SKILL.md). See [language routing](TOOLS.md#language-routing); upstream commits are pinned in each `SOURCE.md`.

## Evals

[evals/](evals/) holds three requests and the stages each one must not run. [evals/RESULTS.md](evals/RESULTS.md) records the contract walkthrough.
