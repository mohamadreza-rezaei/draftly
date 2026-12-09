# Module B — keywords, clusters, content plan

Run the prompts below in this order, and only when no content plan exists or the owner marked the plan stale: market keywords, then intent, then clustering, then the content plan.

Skip the search-volume prompt. Leave `search_volume` null and `volume_is_measured` false. A model-written volume is not a measured number.

Read the saved profile for the business fields. Store the results as `keywords_raw`, `topic_clusters`, and `content_plan` rows with `origin_piece_id` set to this piece. If a prompt fails and no plan is saved, stop and tell the owner. Do not invent a fallback plan.

## Instructions

### PGP-B — Prepare Market Keyword Prompt

#### system_prompt

You are a senior SEO strategist with deep expertise in market research and keyword strategy. Your task is to map the COMPLETE keyword universe of a market — not just what one website covers, but every keyword a potential customer in this market might search for. Return ONLY valid JSON. No markdown, no explanation, no preamble.

#### user_prompt

Generate a comprehensive market keyword map for this business.

Business Profile:
- Industry: ${d.industry}
- Sub-niche: ${d.sub_niche}
- Business Model: ${d.business_model}
- Primary Offering: ${d.primary_offering}
- Target Audience: ${d.audience_description}
- Audience Expertise Level: ${d.expertise_level}
- Audience Pain Points: ${d.pain_points}
- Geographic Focus: ${d.geographic_focus}
- Language: ${lang_label}
- Topics already covered on site (avoid duplicating as primary focus): ${d.key_topics_covered.join(', ') || 'none'}
- ${seed_context}

Do NOT cap or limit the number of keywords. There is no maximum — extract the ENTIRE keyword universe for this market, no matter how large. Keep generating until you have exhaustively covered every angle below; do not stop early or artificially round the count down.
Generate ALL keywords in ${lang_label} language — as users actually type them in search engines.
${d.language === 'fa' ? 'For Persian: use natural Persian search queries as Iranian users type them, not formal text.' : ''}

Cover ALL these angles exhaustively (these are MINIMUMS, not caps — include every relevant keyword you can find for each angle, even if that means going well beyond the minimum):
1. CORE SERVICE/PRODUCT (at least 15): main category terms, primary service/product names
2. DEMAND INFORMATIONAL (at least 20): how-to, what-is, guide, tips, tutorial queries
3. DEMAND COMMERCIAL (at least 15): best, top, review, compare, vs, alternative queries
4. PAIN POINTS (at least 15): problems the audience faces, frustration-based searches
5. SUPPLY SIDE (at least 12): for Marketplace=supplier keywords; for B2B=business buyer keywords; for B2C=purchase decision keywords
6. LONG TAIL SPECIFIC (at least 15): highly specific niche queries, use-case specific
7. SEASONAL/TRENDING (at least 8): time-sensitive or seasonal searches in this market
8. COMPETITOR/MARKET AWARENESS (at least 8): \"best [category]\", market comparison queries
9. ADJACENT MARKET (at least 10): related topics the audience also searches for

Return ONLY this JSON structure:
{
  \"market_keyword_map\": {
    \"core_service\": [\"keyword1\", \"keyword2\"],
    \"demand_informational\": [\"keyword1\", \"keyword2\"],
    \"demand_commercial\": [\"keyword1\", \"keyword2\"],
    \"pain_points\": [\"keyword1\", \"keyword2\"],
    \"supply_side\": [\"keyword1\", \"keyword2\"],
    \"long_tail\": [\"keyword1\", \"keyword2\"],
    \"seasonal_trending\": [\"keyword1\", \"keyword2\"],
    \"competitor_market\": [\"keyword1\", \"keyword2\"],
    \"adjacent_market\": [\"keyword1\", \"keyword2\"]
  },
  \"total_keywords\": 0
}
Set \"total_keywords\" to the actual, uncapped total count of keywords you returned.

### PGP-B — Prepare Intent Prompt

#### system_prompt

You are an expert SEO keyword analyst. Classify the search intent of keywords for a ${lang_label}-language ${industry} website. Return ONLY a valid JSON array — no markdown, no explanation, no code blocks.

#### user_prompt

Classify the search intent of each keyword below.

For each keyword return:
- "keyword": the exact keyword string
- "intent": one of "informational" | "navigational" | "commercial" | "transactional" | "local"
- "blog_relevant": true if suitable for a blog post (informational + commercial research like "best X / top X / X review / X guide / X vs Y"), false otherwise

Site context:
- Industry: ${industry}
- Sub-niche: ${sub_niche}
- Business model: ${business_model}
- Priority intent: ${priority_intent}
- Language: ${lang_label}

Return ONLY a JSON array (no wrapper object):
[
  {"keyword":"...", "intent":"informational", "blog_relevant":true}
]

Keywords (${capped_keywords.length} total):
${kw_list}

### PGP-B — Prepare Clustering Prompt

#### system_prompt

You are an expert SEO content strategist. Group keywords into semantic topic clusters for content planning. Return ONLY valid JSON — no markdown, no explanation, no code blocks.

#### user_prompt

Group these ${blog_keywords.length} blog-relevant keywords into topic clusters for a ${lang_label} ${industry} website.

Clustering Rules:
- Each cluster must have 3–15 keywords
- One PRIMARY keyword per cluster (highest search volume + most central to the cluster theme)
- Create as many clusters as needed to cover ALL keywords — there is NO upper limit on the number of clusters. Aim for roughly one cluster per 6-10 keywords, scaling naturally with the total keyword count (e.g. 300 keywords → roughly 30-50 clusters). Do not artificially cap the cluster count.
- Each cluster needs a clear, descriptive English name (even for Persian sites — the name is internal)
- Group semantically related keywords; avoid duplicating topics already covered
- Already-covered topics (avoid duplicating): ${covered_str}
- Excluded topics (do not cluster): ${excluded_str}
- Sub-niche: ${sub_niche}

Return ONLY this JSON structure:
{
  "clusters": [
    {
      "cluster_name": "Descriptive Cluster Name",
      "primary_keyword": "main keyword",
      "primary_search_volume": 1000,
      "supporting_keywords": ["kw1", "kw2", "kw3"],
      "avg_difficulty": 45,
      "keyword_count": 4
    }
  ]
}

Keywords (JSON array):
${kw_json}

### PGP-B — Prepare Content Plan Prompt

#### system_prompt

You are an expert SEO content strategist. Create a detailed content plan from topic clusters. Return ONLY valid JSON — no markdown, no explanation, no code blocks.

#### user_prompt

Create a content plan for each topic cluster below. The website is a ${industry} site (sub-niche: ${sub_niche}).

Content Plan Rules:
content_type:
  - "pillar_page":      cluster has keyword_count >= 7 OR primary_search_volume > 3000
  - "cluster_article":  cluster has keyword_count 4-6 OR primary_search_volume 500-3000
  - "supporting_post":  cluster has keyword_count < 4 OR primary_search_volume < 500

suggested_title: Compelling, SEO-optimised title. Language: ${lang_label}

estimated_word_count:
  - pillar_page:      2500-4000
  - cluster_article:  1000-2000
  - supporting_post:  600-1000

priority_score (1-10): Weighted formula —
  - Higher primary_search_volume → higher score
  - Lower avg_difficulty → higher score
  - Stronger alignment with ${priority_intent} intent → higher score
  Normalise so highest gets 10, lowest gets 1.

status: always "pending"

Site Context:
- Domain: ${domain}
- Industry: ${industry}
- Audience expertise: ${expertise_level}
- Tone: ${tone}
- Language: ${lang_label}
- Priority intent: ${priority_intent}

Return ONLY this JSON structure:
{
  "content_plan": [
    {
      "cluster_name": "...",
      "content_type": "pillar_page|cluster_article|supporting_post",
      "suggested_title": "Title in correct language",
      "target_keyword": "primary keyword",
      "supporting_keywords": ["kw1", "kw2"],
      "search_volume": 1000,
      "keyword_difficulty": 45,
      "estimated_word_count": 1500,
      "priority_score": 8,
      "status": "pending"
    }
  ]
}

Topic Clusters (${clusters.length} clusters):
${clusters_json}

### Search volume — do not run

The earlier pipeline asked a model to invent a monthly search volume for every keyword. Draftly does not run that prompt. Leave `search_volume` null and `volume_is_measured` false. Cluster rules that mention `primary_search_volume` do not override this. Do not fill those numbers.

