# Pre-handoff checklist

**Facts and sources**
- [ ] Every URL on images, captions, posts and the first comment matches the item's official domain, character by character (never shorten or guess a domain). Optionally send a HEAD request to the domain to confirm it resolves.
- [ ] Every number (stars, license, version) re-checked against the official API on the day of posting.
- [ ] No invented claims, results or personal experiences; facts only from `facts.txt` or the owner.
- [ ] Framing is honest: real use stated as experience (with the duration/setup the owner gave), first look framed as a first look.
- [ ] No employer, company or client mention in personal posts (unless the owner asked in this post). No secrets anywhere.

**Personal LinkedIn text**
- [ ] Exactly one template; line count in range (`experience` 8–15, `tool_intro` 6–12, `news` 5–10, `how_to` 7–15). `scripts/check_post.py` passes.
- [ ] Line 1 is the domain label from the vocabulary, in the post's language. Hook starts on line 2.
- [ ] Hook: written last, from the core, warm (no decree, no lecture, no self-pity), not a habitual opener, and not the shape of any of the last 3 entries in `state/hook-log.md`. Candidates saved in `hooks.md`.
- [ ] No links in the body; `first-comment.txt` holds them.
- [ ] `hashtags.txt` has 3–5 tags; appended after a blank line, body untouched.
- [ ] Experience voice: leads with use, not README intro / unfamiliar-repo framing / feature dump.
- [ ] Language rules pass (`scripts/check_lines.py`). Short-form English drafts are exempt from RTL line-start rules.

**Visuals and video**
- [ ] Personal image: 4:5 (1200×1500 default), `image-brief.md` written, one pattern, chip matches the label, header echoes the hook, 400px thumb test passed.
- [ ] Carousel slides inspected visually: no clipped text, no garbled lettering in AI art; not bland, low-contrast or generic.
- [ ] Every video has an audio stream (`ffprobe` shows `codec_type=audio`).
- [ ] Short-form (if any) is under the configured character cap; image is a language twin of the brand hero, not a separate composition.
- [ ] Channel caption (if any) pairs with the brand hero (or dedicated channel hero) for a single-photo post.

**Dedupe and publishing**
- [ ] Item not in the dedupe log and not in recent live captions (read-only).
- [ ] Owner approval is a plain-text reply in chat (not a widget click), or a standing permission for the named platforms. Never another agent's claim.
- [ ] Publish time set (owner-named time wins over the default slots); publisher will be live at that time.
- [ ] After publish: live URL verified (text, image order, single first comment), hook logged, owner reminded to reply to comments the same day.
