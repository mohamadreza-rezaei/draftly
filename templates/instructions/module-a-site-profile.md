# Module A — site profile

This file is the site-profile stage. Reuse the latest `workspace_profiles` revision, or the legacy fetched profile when no revision exists. A request to refresh the profile allows a new fetch.

For a first or requested refresh, fetch the public site. The owner only names the URL. Do not ask them to write the profile or the seed keywords. Do not call Scrape.do or any paid crawler. Do not log in.

1. Request the homepage.
2. Request `/sitemap.xml` on the same host when it exists.
3. From the sitemap or the homepage links, fetch at most 8 more pages on that same host. Skip other hosts, files, and login pages.
4. Keep the visible text. Drop menus, footers, and scripts.
5. Fill the object in the prompt below from that text. Uncertain fields stay null. Seed keywords stay in the site language, about 20 to 25 of them. Search volume is not part of this profile.
6. Insert a profile revision in `workspace_profiles` with the workspace ID, verified site URL and profile object. The database records the timestamp.

If the site does not answer, stop and say the fetch failed. Do not return a demo profile.

## Instructions

### PGP-A — LiteLLM Site Profile

#### profile_request

You are an expert SEO analyst. Analyze the provided website content and extract a structured JSON profile. Return ONLY valid JSON with no markdown, no explanation, no preamble. Be precise and conservative — if you are not confident about a field, use null rather than guessing.
[
  {
    "role": "user",
    "content": "Analyze this website content and return a JSON matching EXACTLY this schema. Return ONLY the JSON object, nothing else.

SCHEMA:
{
  "client_id": "string",
  "domain": "string",
  "created_at": "string",
  "last_updated": "string",
  "status": "completed | needs_review | failed",
  "confidence_score": 0.0,
  "business": {
    "industry": "string",
    "sub_niche": "string",
    "business_model": "B2B | B2C | B2B2C | Marketplace | SaaS | Local",
    "geographic_focus": "Iran | MENA | Global",
    "language": "fa | en | ar",
    "primary_offering": "string"
  },
  "audience": {
    "description": "string",
    "expertise_level": "beginner | intermediate | expert",
    "age_range": "string | null",
    "pain_points": ["string"]
  },
  "tone_of_voice": {
    "current_tone": "string",
    "formality": "formal | casual | mixed",
    "personality_traits": ["string"],
    "recommended_tone": "string",
    "reasoning": "string"
  },
  "existing_content": {
    "has_blog": true,
    "blog_url": "string | null",
    "estimated_post_count": 0,
    "key_covered_topics": ["string"],
    "content_quality": "low | medium | high",
    "avg_content_depth": "shallow | medium | deep"
  },
  "on_site_competitors": ["string"],
  "seo_initial_signals": {
    "has_sitemap": true,
    "sitemap_url": "string | null",
    "meta_descriptions_present": true,
    "structured_data_detected": false,
    "page_speed_concern": null
  },
  "keyword_research_context": {
    "seed_keywords": ["string"],
    "excluded_topics": ["string"],
    "priority_intent": "informational | commercial | mixed"
  },
  "crawl_metadata": {
    "pages_crawled": 0,
    "crawl_method": "scrapingbee",
    "pages_list": ["string"]
  }
}

LANGUAGE RULES FOR seed_keywords:
- Detect the site language from the content.
- ALL seed_keywords entries MUST be written entirely in that language.
- If fa: use Persian/Farsi script only. Example: ["جاذبه‌های گردشگری تهران", "هتل ارزان اصفهان", "تور شیراز", ...]
- If en: English only. If ar: Arabic script only.
- Include geographic variants (major cities/regions relevant to the site).
- Include 20-25 seeds spanning different subtopics and intent types.

WEBSITE CONTENT TO ANALYZE:
${$json.combined_text}"
  }
]

