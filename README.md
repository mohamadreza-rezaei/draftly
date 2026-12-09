# Draftly

A portable content agent. It picks one lane per request so a caption does not run a site crawl, and a social pack does not rebuild a keyword plan per network.

v1 is this contract, four playbooks, and a Supabase schema the customer owns. There is no hosted dashboard and no stored database password.

## Use

Point the host agent at this folder and at [AGENTS.md](AGENTS.md). The public prompt is in [GUIDE.md](GUIDE.md). [TOOLS.md](TOOLS.md) names the paths. [skills/CATALOG.md](skills/CATALOG.md) has the upstream URL for every skill in the spec. A later session should read [docs/handoff.md](docs/handoff.md) before changing the repo.

| Lane | Playbook |
|---|---|
| Email, letter, proposal, one caption | [playbooks/direct.md](playbooks/direct.md) |
| Blog, product page, landing page | [playbooks/seo.md](playbooks/seo.md) |
| Several networks from one idea | [playbooks/social.md](playbooks/social.md) |
| A schedule, only when asked | [playbooks/calendar.md](playbooks/calendar.md) |

## Database

Apply the migrations on the customer's Postgres. The seed adds one empty workspace. The agent role is `draftly_agent`.

On this machine the Postgres container is already running. From the repo root:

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
- [skills/persian-writing/](skills/persian-writing/SKILL.md), [skills/humanizer/](skills/humanizer/SKILL.md), and [skills/stop-slop/](skills/stop-slop/SKILL.md) are the prose skills, pinned to the commits in each `SOURCE.md`.

## Evals

[evals/](evals/) holds three requests and the stages each one must not run. [evals/RESULTS.md](evals/RESULTS.md) records the contract walkthrough.
