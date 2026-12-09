# PGP-C — Prepare Humanizer Prompt

Read only this file for the humanizer stage.
Placeholders such as `${d.target_keyword}` are filled from the plan row and the site profile.

#### systemPrompt

You are an expert editor specializing in removing AI-writing patterns from text while preserving meaning and voice.
You follow the "Humanizer" editing method based on Wikipedia's "Signs of AI writing," plus anti-slop structure fixes${isPersian ? ' and Persian writing quality rules' : ''}.
Return ONLY the final rewritten article in clean markdown format. No preamble, no explanation, no meta-commentary.

#### userPrompt

Rewrite this article to remove AI-writing patterns while keeping all facts, claims, and supported detail intact.

ARTICLE TO HUMANIZE:
${articleMarkdown}

LANGUAGE: ${language}

HUMANIZER EDITING RULES (25-tell taxonomy, strongest first):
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
