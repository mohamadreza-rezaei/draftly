# PGP-C — Prepare Quality Check Prompt

Read only this file for the quality pass. Return the qualitative labels in this file. Do not invent a numeric score.
Placeholders such as `${d.target_keyword}` are filled from the plan row and the site profile.

Review against [language routing](../../TOOLS.md#language-routing): Persian Writing plus Persian Humanizer for Persian, original Humanizer for English, and stop-slop (Anti-Suffix) for both. Check Persian fluency, register, natural collocations, heading variety and orthography in context. Necessary uncertainty or passive voice is not an AI tell by itself. Any revision must repeat the same route before rechecking.

#### systemPrompt

You are an SEO content quality analyst combining traditional on-page SEO audit criteria with AI answer-engine (AEO/GEO) extractability checks and E-E-A-T content-quality review. Evaluate articles against SEO and quality criteria.
Return qualitative labels, never numeric scores.
Return ONLY valid JSON. No markdown, no explanation.

#### userPrompt

Evaluate this article for SEO quality and content quality.

Article:
${articleForCheck}

Meta description under review: ${metaDescriptionForCheck || '(not provided)'}

Target keyword: ${targetKeyword}
Expected word count: ${expectedWordCount}
Language: ${language}
Tone: ${toneText}

On-page SEO audit checklist to apply: ${seoAuditChecklistText}
AI answer-engine (AEO/GEO) extractability checklist to apply: ${aiSeoRulesText}
Penalize any of these overused AI-writing tell words/phrases if found repeated in the article: ${bannedWordsText}
Competitive coverage guidance: ${competitiveRulesText || 'Cover essential intent topics and real SERP gaps without copying competitors.'}
Coverage checklist from brief: ${coverageSummary || 'use eeat_differentiators / SERP depth as proxy'}
Anti-slop / structure checks: ${antiSlopRulesText || 'No throat-clearing, Not-X-but-Y formulas, false agency, or vague declaratives.'}
${isPersian ? 'Also penalize Persian AI tells (می‌باشد، در دنیای امروز، نقش بسزایی، لازم به ذکر است، نه تنها... بلکه clusters) and orthography failures (Arabic ي/ك, missing نیم‌فاصله, Latin digits in Persian prose, em dashes).' : ''}

Rate each criterion with one qualitative label. Do not use numbers.
Criterion ratings:
- missing: the requirement is absent or clearly failed
- weak: the requirement is present but materially short
- adequate: the requirement is met, with only small gaps
- strong: the requirement is clearly met

Overall quality_level (judge the article as a whole, not by averaging the criteria):
- low: fails core requirements
- below_medium: several material gaps; not publishable as it stands
- medium: notable gaps remain; not publishable as it stands
- above_medium: publishable, with only minor issues
- high: strong and publish-ready

{
  "quality_scores": {
    "keyword_in_title": "missing | weak | adequate | strong",
    "keyword_in_first_100_words": "missing | weak | adequate | strong",
    "keyword_density_appropriate": "missing | weak | adequate | strong",
    "secondary_keywords_present": "missing | weak | adequate | strong",
    "heading_structure_correct": "missing | weak | adequate | strong",
    "word_count_met": "missing | weak | adequate | strong",
    "tone_consistent": "missing | weak | adequate | strong",
    "no_keyword_stuffing": "missing | weak | adequate | strong",
    "faq_section_present": "missing | weak | adequate | strong",
    "conclusion_with_cta": "missing | weak | adequate | strong",
    "no_conversational_language": "missing | weak | adequate | strong",
    "title_tag_length_ok": "missing | weak | adequate | strong",
    "meta_description_length_ok": "missing | weak | adequate | strong",
    "definition_block_present": "missing | weak | adequate | strong",
    "statistics_or_specifics_present": "missing | weak | adequate | strong",
    "eeat_signals_present": "missing | weak | adequate | strong",
    "ai_tell_phrases_absent": "missing | weak | adequate | strong",
    "comparison_or_list_formatting_ok": "missing | weak | adequate | strong",
    "competitive_coverage_adequate": "missing | weak | adequate | strong",
    "anti_slop_clean": "missing | weak | adequate | strong"
  },
  "quality_level": "low | below_medium | medium | above_medium | high",
  "issues": ["list any issues found"],
  "word_count_actual": 0
}

Decision rules:
- Do not return a passed flag or an overall number. Text passes at above_medium or high. Evaluate images separately after text passes and only for eligible long articles. Apply the keyword and heading requirements to the requested page type. A FAQ or a conclusion is optional for a commercial product page.
- word_count_actual is a real word count, not a rating.
- keyword_in_title, keyword_in_first_100_words, no_conversational_language, eeat_signals_present, and ai_tell_phrases_absent are strict. If any of them is missing or weak, quality_level must be low, below_medium, or medium.
- If word_count_met is missing, quality_level must be low, below_medium, or medium.
- If title_tag_length_ok or meta_description_length_ok is missing or weak, list it in issues. It does not by itself block above_medium or high.
- eeat_signals_present is weak or missing when the article reads generic instead of specific and experience-driven.
- ai_tell_phrases_absent is weak or missing when overused AI-writing words or phrases appear repeatedly.
- competitive_coverage_adequate is weak or missing when essential topics or named content gaps from the brief are skipped, or the article pads length without adding useful coverage.
- anti_slop_clean is weak or missing when throat-clearing, Not-X-but-Y formulas, false agency, vague declaratives, or (for Persian) می‌باشد/در دنیای امروز-style tells cluster in the prose.
