# Hooks and the hook log

The hook is the line (or two) after the domain label: the only thing most readers see before "see more". The image header echoes it.

## Rules
- **Write it last.** First write CORE (what the post is about, one sentence) and SCROLL-STOP (why a reader who doesn't know the tool would expand it, one sentence), then the body, then the hook.
- **From the core.** A reader who sees only the hook must know the subject of the post. Never hang it on a side detail: a setup step, connecting a provider, a license note.
- **Short.** About 4–10 words on the first hook line; an optional second line adds tension or context.
- **Warm.** Invite the reader in as a peer. Automatic fails: imperatives, "you must / never" decrees, absolute verdicts ("X has no place here"), lecturing "you", contrarian dunks ("everyone's installing it, not me"), sad or self-pitying openers, arrogance.
- **Dynamic.** No fixed sentence starter filled with a new noun. Retire any opener that has become a habit (e.g. "I wanted to…", "It wasn't clear to me…", "I thought… then I saw…").
- **No repeated shape.** Consecutive posts never share a hook shape; the shapes of the **last 3 published posts** are off-limits.
- **Language.** Starts with a word in the post's language (never a Latin tool name in RTL posts). No tool name as the very first word, no "If you…" opener, no clickbait, no fake vulnerability.

## Shape menu (shapes, not sentence starters)
1. Surprising concrete fact or number from the post.
2. Vivid scene: a short picture of a moment.
3. Short line of dialogue, in spoken rhythm.
4. Contrast, stated softly, not as a law.
5. Direct question to the reader (optional, never the default).
6. Small confession, light, never self-pity.
7. Counterintuitive claim, stated softly (a lean, not a decree).
8. "What happened when": a time-anchored moment from real work.
9. Object or artifact in close-up: a file, a screen, a line, a folder.
10. Quiet noticing: something caught mid-work.
11. Possibility / thought experiment ("maybe one day we'll…").
12. Two-question frame or an opinion lens that sorts the topic.

## Candidate procedure
1. Write CORE and SCROLL-STOP.
2. Read the hook log and note the shapes of the last 3 published posts. They are forbidden.
3. Draft at least five candidates, each a different allowed shape, each with an optional line 2. Label each shape.
4. Score each on relevance, warmth and curiosity (0–2). Relevance must be 2.
5. Pick the best; keep one alternate of a different shape. Save the candidates to `hooks.md` in the post folder.
6. The image header echoes the chosen hook in the same tone. Never punch it up into a harsher slogan.

**Test:** cover everything after the hook. Would someone who has never heard of the tool tap "see more"? Would a peer feel invited, not talked down to or pitied? Could the last two hooks be made by swapping one noun into the same sentence? If yes, rewrite.

## Log format (`state/hook-log.md`, append-only)
One line per **published** post, appended right after the live URL is verified:

```
- <YYYY-MM-DD HH:MM> | <slug> | <domain label> | «<hook text>» | <shape> | <live URL>
```

Example:

```
- 2026-01-15 15:30 | example-tool | AI agent tool | «Three weeks in, the agent still asks before it sends anything.» | surprising concrete fact | https://www.linkedin.com/feed/update/EXAMPLE
```

Never edit old lines; drafts that weren't published don't go in the log. `scripts/check_post.py --hook-log state/hook-log.md` prints the last three shapes to avoid.
