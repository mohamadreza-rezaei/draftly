# Draftly

A portable content agent. It picks one lane per request so a caption does not run a site crawl, and a social pack does not rebuild a keyword plan per network.

v1 is this contract, four playbooks, and a Supabase schema the customer owns. There is no hosted dashboard and no stored database password.

## Use

Point the host agent at this folder and at [AGENTS.md](AGENTS.md). Skills it may read are listed in [TOOLS.md](TOOLS.md). They are not copied into this repo.

| Lane | Playbook |
|---|---|
| Email, letter, proposal, one caption | [playbooks/direct.md](playbooks/direct.md) |
| Blog, product page, landing page | [playbooks/seo.md](playbooks/seo.md) |
| Several networks from one idea | [playbooks/social.md](playbooks/social.md) |
| A schedule, only when asked | [playbooks/calendar.md](playbooks/calendar.md) |

## Database

Apply [supabase/migrations/0001_init.sql](supabase/migrations/0001_init.sql) on the customer's Postgres. The seed adds one empty workspace. The agent role is `draftly_agent`.

```bash
psql "$DRAFTLY_DB_URL" -v ON_ERROR_STOP=1 -f supabase/migrations/0001_init.sql
psql "$DRAFTLY_DB_URL" -v ON_ERROR_STOP=1 -f supabase/seed.sql
psql "$DRAFTLY_DB_URL" -v ON_ERROR_STOP=1 -f supabase/tests/check_grants.sql
```

## Evals

[evals/](evals/) holds three requests and the stages each one must not run. [evals/RESULTS.md](evals/RESULTS.md) records the contract walkthrough.
