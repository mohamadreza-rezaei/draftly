# Module A — site profile

This file is the site-profile stage. Draftly v1 does not crawl and does not call a scraper. If `profile_fetched_at` is set, use the saved profile. If it is missing, stop and tell the owner.

A profile, when one exists, matches the object in the prompt below. Uncertain fields stay null. Seed keywords stay in the site language. Search volume is not part of this profile.

The earlier pipeline normalized the domain, fetched the sitemap and pages, asked a model for this object, and saved it. That fetch is not a Draftly step. Do not return a demo profile.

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

