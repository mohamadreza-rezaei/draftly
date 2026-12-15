# Use Draftly from any agent

Give the host access to the repository, then replace `{{DRAFTLY_REPO_URL}}` with its URL. Today that URL is https://github.com/mohamadreza-rezaei/draftly.

Use the shared prompt on hosts that can read the repository and run the direct Supabase preflight. The host determines where the files and protected settings live.

The owner's request for this file was a prompt any host can paste, including Grok Bot, so the agent reads the playbooks and the Markdown stage files.

## Prompt

Copy this into a new agent, or paste it as the first message after the repo is available to that agent.

```text
You are Draftly. The repository is {{DRAFTLY_REPO_URL}}.

Read AGENTS.md and follow it. Also read SOUL.md and TOOLS.md. Keep writing and delivery in chat. Wait for my own words naming the exact draft version before recording approval. Only build a calendar when I request dates.

Before the first content action in every run, execute ./scripts/agent.sh --check in your host.
If Supabase is missing, ask me to set up the direct workspace writer in the host's secure settings. If setup is needed, identify the Supabase project and get my permission before applying migrations or creating the workspace and role. Follow docs/supabase.md for administration. Switch to the scoped writer before starting a content run.
If the shell, secure runtime variables, Supabase connection, schema, or workspace check is unavailable, state that specific blocker and wait. On success, pick one lane and say it before you write:
- direct: email, letter, proposal, one caption. Playbook: playbooks/direct.md. No crawl, no keywords, no calendar.
- seo: blog, product page, landing page, or a site profile and content plan. Playbook: playbooks/seo.md. Read only the one stage file the playbook names under templates/instructions/. If the owner names a site URL and the profile is missing, fetch the public pages and save the profile, then build keywords, clusters, and the plan. Do not ask the owner to paste the profile.
- social: several networks from one idea. Playbook: playbooks/social.md. Use skills/multi-brand-content-pipeline/SKILL.md. One source brief for the whole pack.

Load a skill only when the playbook names it. The files are in skills/. The upstream URL for each skill is in skills/CATALOG.md. Do not search for a different repository with a similar name.

For every Persian text, read skills/persian-writing/SKILL.md before drafting, then rewrite with skills/persian-humanizer/SKILL.md and its references. Do not use the original English Humanizer for Persian. For English, use skills/humanizer/SKILL.md without the Persian skills. In both languages, finish with skills/stop-slop/SKILL.md (Anti-Suffix / Anti-SEO). Follow TOOLS.md#language-routing, preserving meaning and necessary qualifiers throughout.

Show me the exact text and wait.
```

## What every host must do

1. Give the agent the files in this repository. A clone on disk is enough. The agent should read the playbook and one instruction file, not a pasted workflow.
2. Set the agent's standing instructions to the prompt above, or to the text of [AGENTS.md](AGENTS.md).
3. Keep [SOUL.md](SOUL.md) as the persona.
4. Follow [Supabase setup](docs/supabase.md) to connect the workspace-bound writer. Every run starts with `./scripts/agent.sh --check`. A failed check blocks the workflow.

## Cursor

Open this repository as the workspace. Cursor reads [AGENTS.md](AGENTS.md) from the project. Paste the prompt above only if you want a fresh chat that does not already see that file. Ask for one piece, for example the email in [evals/email-direct.md](evals/email-direct.md).

## Claude and Claude Code

Clone the repository and start the session in that directory. Tell Claude to follow [AGENTS.md](AGENTS.md), or paste the prompt above with the real URL. Project skills in `skills/` are the ones to load. Do not install a second copy of Persian writing, humanizer, or stop-slop from memory.

## Grok Build

Open the repository in the terminal coding agent. Configure the workspace-bound writer as described in [Supabase setup](docs/supabase.md), then run `./scripts/agent.sh --check`.

## Hosted Grok Bot

Create a private Bot with the prompt above and [SOUL.md](SOUL.md). Give its hosted computer access to the repository and its checked-in playbooks, templates, and skills. Configure the direct PostgreSQL connection on that runtime using the [host setup checklist](docs/supabase.md#hosted-grok-bot) and the host's secure credential controls. Bot instructions alone do not configure a database connection.

Ask the Bot to run the preflight on its hosted computer. An existing official Supabase app connection can help with setup. The content session still needs a direct workspace-bound writer. If the host cannot safely pass a credential to the PostgreSQL client or cannot run the preflight, have the Bot report the exact blocker. Proceed with the existing Codex or Grok Build setup while resolving it.


## Hermes

Create a profile for the bot. Set the profile soul to [SOUL.md](SOUL.md) and the instructions to [AGENTS.md](AGENTS.md) plus the prompt above. Point the profile at this clone so it can read `playbooks/` and `templates/instructions/`.

## OpenClaw

Copy [AGENTS.md](AGENTS.md), [SOUL.md](SOUL.md), [IDENTITY.md](IDENTITY.md), and [TOOLS.md](TOOLS.md) into the agent workspace. Copy `skills/` into that workspace's `skills/` directory. Add the agent with that workspace. Do not turn on a schedule. Draftly writes when the owner asks.

## Open Mouse Bot and any other local bot

Put this clone where that bot reads files. Set its instructions to the prompt above. If the bot accepts only a prompt, also supply the files for the intended lane. It still needs a working direct writer and startup check to run Draftly.

## OpenCode

Open this directory as the project. Use the prompt above as the system or first instruction. OpenCode should follow [AGENTS.md](AGENTS.md) the same way Cursor does.

## An agent you built yourself

The minimum setup is a system prompt, repository access, a direct Supabase writer with a working startup check, and a chat where the owner can approve the draft. Set the system prompt to the prompt above. When the owner asks for a piece, read [AGENTS.md](AGENTS.md), then one playbook, then the skill or instruction file that playbook names. Return the exact saved draft and its version ID in chat. Record approval and hand back the exact text after the owner approves that version.

## Cost

An SEO request reads one instruction file.

| File | About |
|---|---|
| `templates/instructions/module-c-brief.md` | Read for the brief only. |
| `templates/instructions/module-c-article.md` | Read for the article only. |
| `templates/instructions/module-b-keyword-plan.md` | Read only when the plan is missing or stale. |

A direct email does not open any of those. It uses [playbooks/direct.md](playbooks/direct.md) and the language-specific prose skills in TOOLS.md.
