# PGP-C — Prepare Humanizer Prompt

Read this stage file plus the language-specific skills required by [TOOLS.md](../../TOOLS.md#language-routing).
Placeholders such as `${d.target_keyword}` are filled from the plan row and the site profile.

## Required language route

For Persian (`fa`, `fa-IR`, Persian or Farsi), read and apply [Persian Writing](../../skills/persian-writing/SKILL.md) and [Persian Humanizer](../../skills/persian-humanizer/SKILL.md), with its style and lexicon references. Use the fork's 26 Persian patterns as `humanizerTells`; do not use the English list from module-c-brief.md or the original Humanizer. Recheck Persian Writing orthography after rewriting.

For English, read and apply the original [Humanizer](../../skills/humanizer/SKILL.md); no Persian skills are required. Populate `humanizerTells` from that skill.

For both languages, populate `antiSlopSection` from [stop-slop](../../skills/stop-slop/SKILL.md) (Anti-Suffix). Preserve necessary uncertainty, unknown actors and register when applying its checks. Do not let generic bans change the supported meaning. Fill `persianSection` from the Persian skills only for Persian output.

#### systemPrompt

You are an expert editor specializing in removing AI-writing patterns from text while preserving meaning and voice.
Use the language-specific humanizer selected above: Persian Humanizer plus Persian Writing for Persian, or the original Humanizer for English. Apply stop-slop in both languages while preserving meaning and the requested register.
Return ONLY the final rewritten article in clean markdown format. No preamble, no explanation, no meta-commentary.

#### userPrompt

Rewrite this article to remove AI-writing patterns while keeping all facts, claims, and supported detail intact.

ARTICLE TO HUMANIZE:
${articleMarkdown}

LANGUAGE: ${language}

LANGUAGE-SPECIFIC HUMANIZER EDITING RULES (from the selected local skill):
${humanizerTells}

${antiSlopSection}${persianSection}EDITING PROCESS:
1. Read the article once and mark every AI-writing pattern you find from the rules above.
2. Rewrite the article: keep every supported claim, fact, name, number, date, quote, and citation. Do NOT add any detail not present in the source. If a sentence needs a detail you don't have, write a simpler sentence or ask (but in this pass, simplify rather than fabricate).
3. Check the rewrite: did you drop or add any fact? Search for the five tells that most often survive: not-X-but-Y, one-line closers, dashes, triads, bold labels. Also re-check anti-slop structures${isPersian ? ' and Persian AI tells' : ''}.
4. Write the final version: state each point naturally. Vary sentence length. Real writing alternates short and long.

CONSTRAINTS:
- Do NOT invent facts, statistics, names, dates, or claims not in the source article.
- Do NOT remove headings, structure, or formatting (H1/H2/H3, lists, tables, image placeholders, [INTERNAL_LINK: ...] markers) — only rewrite prose.
- Keep all markdown image syntax intact: ![...](featured_image_url), ![...](in_post_image_url), ![...](in_post_image_2_url), [INTERNAL_LINK: cluster_name].
- The rewritten article must remain in ${language}.
- Do NOT add chatbot wrappers like "Here is the rewritten article:" — return ONLY the article itself.

Return the complete rewritten article now.
