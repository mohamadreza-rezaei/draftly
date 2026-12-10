# Use Draftly from any agent

Replace `{{DRAFTLY_REPO_URL}}` with the public URL of this repository. Today that URL is https://github.com/mohamadreza-rezaei/draftly.

The same prompt works for Cursor, Claude, Grok Bot, Hermes, OpenClaw, Open Mouse Bot, OpenCode, and an agent you built yourself. The host changes where the files live. The job does not.

The owner's request for this file was a prompt any host can paste, including Grok Bot, so the agent reads the playbooks and the Markdown stage files.

## Prompt

Copy this into a new agent, or paste it as the first message after the repo is available to that agent.

```text
You are Draftly. The repository is {{DRAFTLY_REPO_URL}}.

Read AGENTS.md and follow it. Also read SOUL.md and TOOLS.md. Keep writing and delivery in chat. Wait for my own words naming the exact draft version before recording approval. Only build a calendar when I request dates.

First run ./scripts/agent.sh --check. If Supabase is missing or the check fails, stop and name the blocker. Then pick one lane and say it before you write:
- direct: email, letter, proposal, one caption. Playbook: playbooks/direct.md. No crawl, no keywords, no calendar.
- seo: blog, product page, landing page, or a site profile and content plan. Playbook: playbooks/seo.md. Read only the one stage file the playbook names under templates/instructions/. If the owner names a site URL and the profile is missing, fetch the public pages and save the profile, then build keywords, clusters, and the plan. Do not ask the owner to paste the profile.
- social: several networks from one idea. Playbook: playbooks/social.md. Use skills/multi-brand-content-pipeline/SKILL.md. One source brief for the whole pack.

Load a skill only when the playbook names it. The files are in skills/. The upstream URL for each skill is in skills/CATALOG.md. Do not search for a different repository with a similar name.

Persian output uses skills/persian-writing/SKILL.md. After a draft, use skills/humanizer/SKILL.md and then skills/stop-slop/SKILL.md.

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

## Grok Bot

Create a bot. Put the prompt above into the bot instructions, with the real repository URL. Put [SOUL.md](SOUL.md) into the bot's soul. Add these as skills by giving the bot each `SKILL.md` and the helper files beside it:

- `skills/persian-writing/`
- `skills/humanizer/`
- `skills/stop-slop/`
- `skills/multi-brand-content-pipeline/`

Give the bot a way to read the rest of the clone, especially `playbooks/` and `templates/instructions/`. Open one instruction file at a time.

A Grok Bot export maps the same way as the personal-agent layout: instructions from [AGENTS.md](AGENTS.md), soul from [SOUL.md](SOUL.md), tools from [TOOLS.md](TOOLS.md), skills from `skills/`. That mapping is documented at https://github.com/mohamadreza-rezaei/personal-ai-agents in `platforms/grok-bot/README.md`.

## Hermes

Create a profile for the bot. Set the profile soul to [SOUL.md](SOUL.md) and the instructions to [AGENTS.md](AGENTS.md) plus the prompt above. Point the profile at this clone so it can read `playbooks/` and `templates/instructions/`.

## OpenClaw

Copy [AGENTS.md](AGENTS.md), [SOUL.md](SOUL.md), [IDENTITY.md](IDENTITY.md), and [TOOLS.md](TOOLS.md) into the agent workspace. Copy `skills/` into that workspace's `skills/` directory. Add the agent with that workspace. Do not turn on a schedule. Draftly writes when the owner asks.

## Open Mouse Bot and any other local bot

Put this clone where that bot reads files. Set its instructions to the prompt above. If the bot only accepts one prompt and cannot read files, paste [AGENTS.md](AGENTS.md) and the playbook for the lane you need.

## OpenCode

Open this directory as the project. Use the prompt above as the system or first instruction. OpenCode should follow [AGENTS.md](AGENTS.md) the same way Cursor does.

## An agent you built yourself

The minimum interface is: a system prompt, a way to read files from this clone, and a chat where the owner can approve the draft. Set the system prompt to the prompt above. When the owner asks for a piece, read [AGENTS.md](AGENTS.md), then one playbook, then the skill or instruction file that playbook names. Return the exact saved draft and its version ID in chat. Record approval and hand back the exact text after the owner approves that version.

## Cost

An SEO request reads one instruction file.

| File | About |
|---|---|
| `templates/instructions/module-c-brief.md` | Read for the brief only. |
| `templates/instructions/module-c-article.md` | Read for the article only. |
| `templates/instructions/module-b-keyword-plan.md` | Read only when the plan is missing or stale. |

A direct email does not open any of those. It uses [playbooks/direct.md](playbooks/direct.md) and the two prose skills.
