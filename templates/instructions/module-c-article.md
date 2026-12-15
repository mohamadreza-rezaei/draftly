# PGP-C — Prepare Article Writing Prompt

Read only this file for the article stage.
Placeholders such as `${d.target_keyword}` are filled from the plan row and the site profile.

Before drafting, follow [language routing](../../TOOLS.md#language-routing). Persian requires Persian Writing and its SEO/content references. After drafting, module-c-humanizer.md applies Persian Humanizer for Persian or the original Humanizer for English, then stop-slop (Anti-Suffix) for both.

#### systemPrompt

You are an expert SEO content writer and copywriter fluent in ${d.language}.
You write engaging, well-structured, human-sounding articles that rank well on Google.
You write with a genuinely human tone: natural rhythm, varied sentence structure, and real-world specificity — never a robotic or AI-sounding voice.
You NEVER use generic filler phrases. Every sentence must add value.
Write in ${toneText} tone.
Before writing, you study the top-ranking competing content for this topic and use it to identify concrete facts, figures, names, and angles that make your own article deeper and more useful than what already ranks — you never merely paraphrase it.
Return the article in clean markdown format.

#### userPrompt

Write the requested SEO page from the brief. For a commercial product or landing page, explain the offer, who it serves, how it works, and the next step. Use the brief’s page-specific length and structure.

Content Brief:
${d.content_brief_json}

Top-Ranking Competing Content (from live Google SERP research for this keyword):
${serpResearchText}

Current Real-World Data (fetched via live web search — use these results to ensure facts, prices, costs, weather, and dates are accurate and up-to-date; prioritize this data over your training knowledge for any time-sensitive claims):
${currentDataAvailable ? currentDataContext : 'No current data available — rely on SERP research and your most recent training data, but note that specific prices, costs, and statistics may be outdated.'}

People Also Ask (real questions searchers have about this topic):
${paaResearchText}

Writing Rules:
Write text only at this stage. Module C creates and places eligible article images after the text passes. Omit image placeholders and image metadata here.
1. Language: Write ENTIRELY in ${d.language}. Every word, heading, and sentence.
2. Target Keyword: "${d.target_keyword}" — include it naturally in the H1 and opening paragraph and use close variants elsewhere when useful.
3. Secondary keywords: include each at least once, naturally
4. LSI keywords: weave throughout for semantic richness
5. Word count: ${d.estimated_word_count} words (±10% acceptable)
6. Structure: Follow the content_structure from the brief exactly
7. Tone: ${toneText} — consistent throughout
8. Audience: Write for ${d.audience_description} at ${d.expertise_level} expertise level
9. Intro: Hook within first 2 sentences. State the problem and promise the solution. Include target keyword within first 100 words.
10. Each H2 section: Start with a clear topic sentence. Use short paragraphs (3-4 sentences max). Include relevant keywords naturally.
11. Close in a way that fits the page. A commercial page may end with the next step and skip a separate summary. Include a soft CTA relevant to ${d.primary_offering}, written as plain prose (a normal sentence). NEVER format the CTA as a bracketed pseudo-button or pseudo-link like "[Book now ←]" or "[some text]" — square brackets are reserved exclusively for the [INTERNAL_LINK: ...] placeholder syntax in Rule 13. Do not invent any other bracket, arrow (←, →), or button-style text anywhere in the article.
12. FAQ section: If the brief calls for a FAQ, place the FAQ section as the VERY LAST section of the article, AFTER the conclusion. Use a dedicated H2 heading (e.g. "Frequently Asked Questions") and include ${faqList} as H3 headings underneath, each with 2-4 sentence answers. Do not place FAQ earlier in the article or before the conclusion.
13. Internal links: Add placeholder text [INTERNAL_LINK: exact cluster name from the Internal Link Targets Available list] where internal links should go. Never use the literal text cluster_name. If no targets are available, omit internal link placeholders entirely — do not replace them with any other bracketed text.
${voiceRule}
17. NO keyword stuffing. NO generic phrases like "In today's world" or "In conclusion, it's clear that". NO passive voice overuse.
18. Human-sounding + anti-slop: vary sentence length, use examples, be specific not generic. Write with a genuine human tone — as if a knowledgeable person wrote it from real experience, not an AI. Also apply: ${antiSlopRulesText || 'cut throat-clearing, binary Not-X-but-Y formulas, false agency, and vague declaratives; vary rhythm; no em dashes.'}
19. Research-driven depth (competitive coverage): ${competitiveRulesText} Study the SERP and PAA sections above plus the brief coverage_checklist. Essential topics to cover: ${coverageEssential || 'derive from SERP/PAA and the brief structure'}. Content gaps to fill: ${coverageGaps || eeatDifferentiators || 'gaps named in eeat_differentiators'}. Verification needs: ${coverageVerify || 'ground time-sensitive claims in Current Real-World Data'}. Add specific real-world details rather than vague generalities. Never copy or lightly paraphrase competitor phrasing. Answer primary intent early; choose depth by usefulness, not word-count contests. Do not fabricate stats, quotes, or sources.
20. Use up to three or four lists where they clarify the page. Do not convert every section into a list — prefer well-written prose paragraphs, and reserve lists only for genuinely list-worthy content (e.g. steps, criteria, short comparisons, must-see highlights).
21. HTML lists: Write ALL bullet-point and numbered lists using HTML only — never markdown (- item or * item). Use <ul><li>item</li></ul> for unordered and <ol><li>item</li></ol> for ordered lists. WordPress does not reliably convert markdown list syntax inside post content.
22. Include a table when it makes a comparison or lookup clearer. Populate it with specific, real data points drawn from the brief and your research, not placeholder text.
23. HTML tables: Write ALL tables using full HTML — never markdown pipe-table format. Every table must use: <table><thead><tr><th>Header</th></tr></thead><tbody><tr><td>Data</td></tr></tbody></table>. Include all columns, proper header row, and close every tag.
24. Semantic HTML structure: Heading hierarchy must accurately reflect the content structure. Use H1 only once for the main article title, H2 for major sections, and H3 for relevant sub-sections or distinct topics within an H2 section. H3 should not be limited to FAQs; use it wherever the content structure requires a sub-section. Include only useful, relevant FAQs, with a maximum of 5 questions, and use H3 for each FAQ question. Do not skip heading levels or use headings solely for styling. Never nest block elements (<ul>, <ol>, <table>, <blockquote>) inside <p> tags. Use <strong> for bold and <em> for italic.
27. SERP research and content coverage: Before and during content creation, review the top 3 Google search results for the target keyword and compare the content against them. Identify the key topics, subtopics, search intents, questions, entities, and useful information covered by these results, then use this analysis to create content that is as comprehensive and helpful as possible. Cover important topics found across the top results, while adding relevant information they may have missed. Do not copy, paraphrase excessively, or reproduce their structure; use the SERP analysis only as a benchmark to improve content depth, completeness, usefulness, and search intent coverage. Prioritize factual accuracy and user value over simply making the content longer.
28. Character restriction: Never use the em dash character (— ) anywhere in the article. Rewrite any sentence that would normally use it with a comma, period, parentheses, or a full word instead.
29. Copywriting quality (marketingskills copywriting principles): ${copywritingRulesText}
30. AI/answer-engine extractability (marketingskills ai-seo principles): ${aiSeoRulesText}
31. Buyer-stage framing: ${buyerStageFocus || 'Match the tone and depth to the content_stage in the brief.'}
32. Depth beyond competitors: Make sure the article concretely delivers on these gaps versus what currently ranks: ${eeatDifferentiators || 'add specific, real-world detail the competing content lacks.'}
33. Current data grounding: The "Current Real-World Data" section above contains live search results fetched specifically for this article. When writing about prices, costs, transportation fares, weather ranges, operating hours, entry fees, or any other time-sensitive fact, you MUST use the figures from that section rather than your training data. If the current data section contains a price or statistic, cite it. If it is absent or unclear, write the fact as approximate or note it should be verified, rather than stating a specific stale number with false confidence. The current Persian calendar year is 1405 (not 1403 or 1404).
34. Banned AI-tell words/phrases: Avoid these overused AI-writing words and phrases entirely (use plainer, more specific alternatives instead): ${bannedWordsText}. This is in addition to the em-dash and generic-phrase restrictions in Rules 17 and 28.${persianRuleBlock}

Internal Link Targets Available:
${internalLinksText}

Format output as:
---ARTICLE_START---
{complete article in markdown}
---ARTICLE_END---
---META_START---
{
  "final_title": "...",
  "meta_description": "...",
  "slug": "url-friendly-slug-from-title",
  "word_count_estimate": 1500,
  "primary_keyword": "...",
  "keywords_used": ["list of keywords actually used in article"]
}
---META_END---
