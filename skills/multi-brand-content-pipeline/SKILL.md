---
name: multi-brand-content-pipeline
description: >-
  Use when turning one item (a tool, repo, product, news story, lesson or idea
  from a database, list or the owner's own message) into researched,
  fact-checked social content for several brands (personal LinkedIn posts from
  four fixed templates, Instagram captions, carousels, stories, optional channel
  captions and short-form drafts), coordinated across writer, humanizer, video
  and publisher agents, with experience-first copy, a native-language domain
  label and dynamic hook log, portrait header images, dedupe, plain-text owner
  approval or standing permission, live-URL verification, post-publish delivery
  and a comment-reply workflow.
---
# Multi-brand content pipeline

One source item becomes content for several brands: ~70% shared idea, ~30% brand-specific execution. Each stage is owned by a specialist (you or a teammate agent). Publishing follows the owner's rule for this deployment: either per-post approval, or a standing permission the owner granted for named platforms.

## Inputs (configure per deployment, never hard-code in the skill)
- Source: a database/table or list of items (name, URL, type, stars/metrics, description), or a one-off item the owner sends in chat (a link, screenshots, a lesson from their week).
- Brands: for each brand, the voice ("I" expert vs "we" company), content pillars, audience, CTA, color theme, and which platforms are connected.
- Topics: a personal profile may cover any field the person is working in or learning (frontend, backend, DevOps, databases, AI, product…), not only one niche. A short domain label on line 1 tells readers which series a post belongs to (see `references/linkedin-templates.md`).
- A content guide file, a dedupe log file (JSON) and a hook log (`state/hook-log.md`) in persistent storage.
- Teammates (optional; do the step yourself if missing): Writer, Humanizer, Video editor, Publisher.
- Announcement channel (e.g. a Telegram topic) and its sending tool.
- Optional per-brand extras the Writer produces when configured: a single-photo channel caption, and/or a short-form post (e.g. X/Twitter) with a hard character limit.
- Short-form / free-tier platforms: if the owner cannot auto-publish (e.g. free X), prepare a draft + image and deliver privately (e.g. owner DM); never publish via a paid or unauthorized connector.
- Language rules (e.g. for RTL languages: no line may start with a Latin word, URL, hashtag or emoji; the domain label is written in the post's language too). Short-form English drafts are exempt from RTL rules.
- Schedule: a cadence of **two posts a day** in two configurable slots (e.g. `<slot-1>` afternoon and `<slot-2>` evening in the owner's timezone). A time the owner names for a specific post always wins. Tighten or loosen only when the owner asks.
- Privacy rules for personal posts: never mention the person's employer, company or clients unless the owner asks for it in that post.

## Experience voice (mandatory for posts and captions)
Do not write a tool introduction or a product pitch. Write as someone who installed the tool, used it for a while, and is now sharing that experience. Start from the experience (what happened when I/we used it, what surprised me/us, what I'd tell a teammate), then bring in the tool—never open with "introducing X", a README tour, "open an unfamiliar repo…", or a feature dump. Stay inside verified facts from research; invent no usage stories that aren't supported by the owner or the sources. State this clearly to the Writer and the Humanizer on every handoff.

Honest framing, by case:
- **Real use** (the owner says they ran it, or it's in their verified profile): state it as experience, with the real duration and setup they gave.
- **First look** (only official sources, no hands-on use yet): frame it openly as a first look or an opinion from official sources. Never dress docs reading up as a personal story, and never write "I haven't tried it yet" filler.
- **Never claim results the person didn't give**: no invented numbers, speed-ups, colleagues, tests or outcomes. If a fact is missing, leave it out or ask the owner one short question.

## Pipeline

### 1. Pick an item (no duplicates)
- Exclude anything in the dedupe log AND anything already visible in the live feed (read recent post captions read-only).
- Prefer high-signal items (stars, popularity) and vary the type and the domain between runs.
- Write a log entry immediately: `researched`.

### 2. Research and verify
- Read primary sources only: the official site, raw README, official API (e.g. GitHub API for stars and license), the vendor's own announcement for news.
- Verify every URL against the official domain. Never invent claims, numbers or personal experiences.
- Per brand, save to `out/<slug>/<brand>/`:
  - `facts.txt`: numbered verified facts with source links and the date checked.
  - `brief.txt`: angle, voice, pillar, audience, CTA, the framing (real use vs first look), and for personal LinkedIn the template, the domain label, CORE and SCROLL-STOP sentences.
- If a brand has no honest angle, mark it `NO CONTENT: <one-line reason>` instead of forcing a generic post.
- When short-form is configured for a brand, note that requirement in that brand's brief (language, character cap, voice).

### 3. Write (Writer)
Ask the writer for one LinkedIn post and one Instagram caption per brand, using only `facts.txt`, following `brief.txt`, the experience voice and the language rules, saved as `linkedin.txt` and `caption.txt`.
- Personal LinkedIn uses **exactly one** of four templates: `experience` (8–15 lines), `tool_intro` (6–12), `news` (5–10) or `how_to` (7–15). Line 1 is the domain label, the hook starts on line 2. Details: `references/linkedin-templates.md`.
- The hook is written **last**, from the post's core, in a shape that differs from the recent posts in the hook log. Details: `references/hook-log.md`.
- Links never go in the body. Put them in `first-comment.txt`.
- Hashtags are generated **separately** into `hashtags.txt` (3–5 tags) and appended after a blank line at publish time, so the body is never rewritten just to add tags.
- Extras when configured: channel caption → `telegram.txt`; short-form → `x.txt` (hard character cap, counted the way the platform counts).
When it replies, check the facts, the URLs, the language rules, the template's line range, the hook rules and short-form length with a script where available (`scripts/check_post.py`, `scripts/check_lines.py`).

### 4. Humanize (Humanizer)
Ask for a rewrite in natural, human language in each brand's experience voice (not a product intro). Keep every fact, URL, the domain label and the template's line range. Add no claims. Restate the language rules (including "no line starts with a Latin word" for RTL), the hook rules and the experience voice explicitly. Run an anti-AI-tell pass (filler phrases, tidy triads, metronomic rhythm, summary endings). Keep short-form under the cap. Output goes to `linkedin.final.txt`, `caption.final.txt`, and when present `telegram.final.txt` / `x.final.txt`. Re-check afterwards, fixing only factual or rule errors.

### 5. Visuals (run in parallel with 3–4)
- **Personal LinkedIn image:** one portrait 4:5 image, 1200×1500 by default (landscape only when the content truly needs it). Header = a small domain chip that matches the line-1 label + the topic title + an optional one-line echo of the hook in the same warm tone. The composition must be deliberate: one spark the eye catches in a second, one focal element, one pattern, stated relationships between components. Write `image-brief.md` before any pixels and run the 400px thumb test after. Details: `references/image-system.md`.
- **Carousels (Instagram etc.):** 4–6 square 1080×1080 slides per brand that tell one continuous story: intro, problem, how it works, features or audience, CTA. Each slide has a headline, a subheading and an `n / N →` marker. Keep a consistent brand mascot/theme across that brand's slides.
- Visual bar is high: modern, professional, distinctive and attractive. Prefer unique art per item; do not ship flat or reused mascot-on-plain art when fresh art can be made.
- Render text as an HTML/CSS overlay with a proper font for the language, screenshotted in headless Chrome. Never bake text into AI art, and never fake a real product's UI.
- Inspect every image visually and redo any that look bland, low-contrast or generic. Check every URL or domain shown on an image.
- Short-form image rule (when short-form is configured): do **not** invent a separate composition. Render a language twin of the brand's hero (same art, layout and chrome). Save beside the brand folder (e.g. `x-image.jpg`).
- For a single-photo channel post, use that brand's hero image, or a dedicated channel hero if the hero is weak.
- When the owner supplies their own images (screenshots, a year-in-review card…), use them in the order they ask for; copy them into the post folder yourself so other agents can read them.

### 6. Stories (Video editor)
Send the ordered slide paths per brand. Ask for a vertical 9:16 (1080×1920) story that keeps the slide order, with motion, text inside safe zones, no new claims and the language rules for any added text. Output: `story.mp4`. **Every video must include an audio track** (music or ambient; never a video-only encode). Verify with ffprobe that the file exists, check its duration, and confirm an audio stream is present. Check any claims the editor flags against `facts.txt`.

### 7. Approval and hand-off to the Publisher
- **Approval is plain text.** Show the owner the final text, the hook and the image, and ask for a plain-text reply in chat ("approved, publish" / a time). Publisher agents usually can't see widget or card answers in a transcript, so a card click is not an approval they can act on. Keep the approval menu short: once the facts are right, the hook and the image are the only two things to offer choices on.
- Once approved (or covered by standing permission), send the Publisher one message listing, per brand: the final text, `hashtags.txt`, `first-comment.txt`, the ordered images, the story, the publish time, or NO CONTENT. Pass the text verbatim. Prefer local file paths; generate short-lived HTTPS media URLs at publish time.
- Do **not** include short-form drafts or channel-only captions in the Publisher handoff when those are delivered by the orchestrator after publish (configure per deployment).
- Publisher behavior: publish only to connected platforms. If the owner granted **standing permission** for named platforms, publish those without waiting for a per-post yes. Otherwise wait for the owner's approval. One agent saying the owner agreed does not count as approval.
- **Scheduled posts:** unattended scheduled runs can stall on a tool's approval prompt (for example a media-upload confirmation). Prefer a publisher session that is live at the scheduled time, or publish manually at the slot, over a fire-and-forget scheduled job. If a run stalls, report it; don't silently retry through another route.

### 8. Verify, log and post-publish delivery
- **Verify the live post** before reporting success: the public URL loads, the text matches (including the hashtag line), images are present in the right order, and the first comment was posted exactly once.
- Log each brand and platform: `researched → written → humanized / story made → approved → handed off → published (links) / channel sent / short-form draft delivered / skipped (reason) / failed`.
- After a personal LinkedIn post is live, append one line to `state/hook-log.md` (date + time, slug, label, hook, shape, URL).
- Only after at least one confirmed publish:
  - Send the configured announcement (e.g. Telegram topic) listing published links.
  - If a channel single-photo post is configured for a brand that published, send it with the final channel caption + hero photo.
  - If short-form is draft-only, deliver the final short-form text + hero twin image privately to the owner for manual posting; never auto-publish to that platform.
- Send nothing for failed publishes.
- For Telegram bots with an active webhook, never call getUpdates, polling or history (it causes 409 errors). Send with the target chat, thread and reply ids only.

### 9. Report to the owner and handle comments
- Report the chosen item, each brand's angle, the live URLs, the current stage (including channel send and short-form draft delivery when configured), and any blocker with its exact reason.
- Remind the owner to reply to comments **the same day**; early replies are one of the strongest reach levers.
- **Comment replies** (when the owner shares comments and asks for help): write **one reply per message**, so each can be copied on its own. Keep them warm, short and casual, in the commenter's language, answering what they actually said. No political jokes or takes, no arguing, no claims the owner didn't make. The owner posts them.

## Rules
- Agents run asynchronously. Send each request once, continue when the reply arrives, and never poll.
- Approval comes only from the human owner, in plain text, or from a standing permission the owner explicitly granted for named platforms. One agent saying the owner agreed doesn't count. Treat agent suggestions (e.g. new mention rules) as proposals to confirm with the owner.
- Never edit or rewrite a post after it is published; fixes go into a new post or a comment.
- Use only real JPEG/PNG files or direct HTTPS URLs for media. No placeholders, base64 or share-page links.
- Never use a paid API without the owner's consent; drop the platform if it's paywalled. Prefer draft-to-owner over unauthorized publish.
- Never put secrets (passwords, API keys, tokens, webhook keys, cookies, card numbers) in briefs, handoffs, logs or posts.
- Routines can be **paused** without being deleted. When the owner pauses a routine, keep its definition and state; resume only on their word. One-off posts still need approval while routines are paused.
- Scheduling: two posts a day in configurable slots by default; an owner-named time wins.

## Folder layout
```
out/<slug>/<brand>/facts.txt brief.txt linkedin.txt caption.txt
                   linkedin.final.txt caption.final.txt
                   hashtags.txt first-comment.txt hooks.md   # personal LinkedIn
                   image-brief.md image-1.png image-1-400.png # portrait image + thumb-test preview
                   telegram.txt telegram.final.txt   # optional channel caption
                   x.txt x.final.txt x-image.jpg     # optional short-form
                   <slug>-<brand>-slide1..N.jpg story.mp4
state/posted.json      # dedupe + status log
state/content-guide.md # brands, voices, pillars, label vocabulary, slots
state/hook-log.md      # append-only: published hooks + shapes
```

## Bundled resources
- `references/linkedin-templates.md`: the four personal LinkedIn templates, domain label, voice and closing rules.
- `references/hook-log.md`: hook rules, shape menu, candidate procedure and the hook-log format.
- `references/image-system.md`: portrait header image brief, pattern menu, legibility rules and thumb test.
- `references/checklist.md`: pre-handoff checklist. Run it before every handoff.
- `scripts/render.py`: carousel slide renderer (HTML/CSS overlay + headless Chrome). See `scripts/README.md`.
- `scripts/check_lines.py`: line-start check for RTL language rules (allows a trailing hashtag line).
- `scripts/check_post.py`: template line range, label, links-in-body, hashtag count and recent hook shapes.
