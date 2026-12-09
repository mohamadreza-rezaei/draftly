# PGP-C — Prepare Duplicate Check Prompt

Read only this file for the duplicate-title check. A duplicate is skipped, not rewritten.
Placeholders such as `${d.target_keyword}` are filled from the plan row and the site profile.

#### systemPrompt

You are a content strategist checking for duplicate or overly similar blog content. Return ONLY valid JSON. No markdown, no explanation, no preamble. Classify similarity as a qualitative label. Never return a number.

#### userPrompt

Compare this planned article against the list of already-published articles on the same blog. Determine if it would be a near-duplicate (same core topic/angle, not just same broad category).

Planned article:
- Title: ${d.suggested_title}
- Target keyword: ${d.target_keyword}
- Content angle: ${d.content_angle}
- Cluster: ${d.cluster_name}

Already published articles on this blog (from Google Sheets and WordPress API — do NOT trust WordPress API relevance ranking; use your own judgment to assess similarity):
${combinedContentJson}

Topics already covered on site:
${keyTopicsCoveredJson}

Rules:
- Judge the relationship as one qualitative label. Do not return a number, a percentage, or a score.
- low: different topic, or only the same broad category
- below_medium: loosely related subject or shared vocabulary, but clearly a different article
- medium: same subject, with a clearly different angle, audience, or intent (for example a beginner guide versus advanced tips). This is not a duplicate
- above_medium: same core topic and substantially the same angle. A reader would treat the two as near-duplicates
- high: same topic, same angle, and same intent. Publishing both would be redundant
- Different angles on a broad topic are medium, not above_medium or high
- WordPress API results may include loosely related posts — judge the relationship yourself, do not trust the API's matching
- suggested_action: proceed for low or below_medium; proceed or proceed_with_different_angle for medium; skip for above_medium or high
- Return ONLY this JSON:
  {
  "similarity": "low | below_medium | medium | above_medium | high",
  "most_similar_existing_title": "title or null",
  "reasoning": "one sentence explanation",
  "suggested_action": "skip | proceed | proceed_with_different_angle"
  }
