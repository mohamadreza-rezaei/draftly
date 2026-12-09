# Personal LinkedIn templates

Use for the personal ("I") brand. Company brands keep their own voice from the content guide. Every personal post uses **exactly one** of four templates. Line counts are non-empty lines **after** the domain label and **before** the hashtag line.

## Layout every post shares

```
<domain label>                ← line 1, 1–4 words, in the post's language
<hook>                        ← line 2, the first thing a reader judges
<hook line 2 / tension>       ← optional

<body, per template>

<close>

#tag1 #tag2 #tag3             ← from hashtags.txt, appended after a blank line
```

- **Domain label (line 1).** A short series tag of the form "kind + field" (e.g. "frontend lesson", "AI agent tool", "DevOps tip"), written **in the post's language** so an RTL post doesn't flip direction. No emoji, hashtag, link or period. Pick from a fixed vocabulary kept in the content guide so the series looks consistent. The label is not the hook and doesn't count toward hook-shape variety.
- **Hook (line 2).** Warm, on-core, a shape not used by the recent posts. Rules and procedure: `hook-log.md`.
- **Paragraphs.** Short paragraphs of 1–3 lines with blank lines between them. Not one sentence per line for the whole post.
- **Links.** Never in the body. They go in `first-comment.txt`, which the publisher posts once, right after the post. A mid-post clause like "sources are in the first comment" is fine; it is never the last line.
- **Hashtags.** 3–5, generated separately into `hashtags.txt` and appended after a blank line at publish time. Mix one or two broad tags with specific ones. The body is never rewritten just to fit tags.
- **Topics.** Any field the person works in or is learning. One idea per post.

## Templates

### 1. `experience` (8–15 lines)
Real use of a tool, a setup, a decision or a mistake from the person's own work.
1. Hook from the strongest moment (what happened, what surprised them).
2. Context: what they were doing and where (one concrete anchor the owner gave you).
3. What happened / what they tried first.
4. The turn: what they found, what it cost (time, money, maintenance, risk).
5. What they do now, and when that wouldn't apply.
6. Close.

Rules: start from the experience, then name the tool. Never README-first, never "I opened an unfamiliar repo", never "when I read the docs" as the story. State the real duration and setup the owner gave (e.g. "used it for about two months on my own machine"). No anchor from the owner = not an `experience` post.

### 2. `tool_intro` (6–12 lines)
One tool or a small set of tools, explained from the reader's side.
1. Hook from the situation or problem the tool solves, not the tool name.
2. What it is, in one plain sentence a non-specialist understands.
3. Who uses it for what, taken from each tool's own README or site. Don't force a shared frame ("for AI agents") onto tools that don't share it.
4. Up to three facts, each turned into a consequence for the reader.
5. The catch (cost, limit, lock-in) or who should skip it.
6. Close.

Rules: plain language, no feature dump, no "I haven't tried it yet" filler. If the person did use it, say so as experience; if not, frame it as a first look from official sources.

### 3. `news` (5–10 lines)
A launch, release or industry move, with the person's own angle.
1. Hook from the angle (why it matters to the reader), not "X just launched Y".
2. What happened, in one or two plain lines, attributed to the source.
3. What it's good for, or how it compares with what readers already use.
4. The person's lean (hedged: "for now", "for me") and where it might not hold.
5. Close.

Rules: never a dry launch announcement. Vendor claims are attributed and then reacted to. A news item with no honest angle from the person goes to a company brand or nowhere.

### 4. `how_to` (7–15 lines)
Steps the reader can follow, with the gotcha that cost time.
1. Hook from the pain or the moment it bit.
2. Where they hit it (one line).
3. 3–6 numbered steps, one line each.
4. The gotcha, next to the step it belongs to.
5. When not to bother.
6. Close.

## Voice
- First person, colloquial written register of the language (not formal/bookish), consistent through the post.
- Borrow the habits of an experienced engineer or lead (tradeoffs, decisions with reasons, cost, team impact, when not to use it) without claiming titles, years or team sizes the person doesn't have.
- At most about three lines of spec facts; every fact supports the point.
- Vary sentence length. One aside or one honest hedge is fine. No tidy triads, no parallel lines that all start the same way.
- Never mention the person's employer, company or clients in personal posts unless the owner asks for it in that post.
- Spell product names exactly as the vendor does, in Latin script when that is the official name.
- Never say an agent wrote the post.

## Closing
Pick one: a specific question only a practitioner could answer (one line), a one-line current lean with a hedge, or a short P.S. with one more concrete detail. A question close at most every other post. Banned: generic "what do you think?", "comment below", summary-of-the-post endings, and the link note as the last line.

## Banned tells (adapt the list to your language)
Openers like "In today's world…", "Let's dive in", "game-changer", "revolutionary", "the key takeaway is", label openers ("Tool: …"), emoji bullets, emoji at line start, "Not only… but also…", conditional openers that filter readers ("If you work with X, …").
