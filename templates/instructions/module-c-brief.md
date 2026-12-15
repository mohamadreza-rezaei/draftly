# PGP-C — Prepare Content Brief Prompt

Read only this file for the brief stage.
Placeholders such as `${d.target_keyword}` are filled from the plan row and the site profile.

#### buyerStageGuidance

- **awareness.** Reader is problem-aware but solution-unaware. Lead with a clear, self-contained "what is X" definition in the first paragraph, establish the problem in relatable terms, and avoid pushing the product/offering early. Favor modifiers like "what is," "how to," "guide to."
- **consideration.** Reader is comparing options. Include a genuine, honest comparison or pros/cons framing, name real alternatives or approaches, and be transparent about trade-offs rather than one-sided. Favor modifiers like "best," "vs," "alternatives," "comparison."
- **decision.** Reader is close to choosing. Be concrete about outcomes, cost/effort, and next steps; reduce remaining friction/uncertainty. Favor modifiers like "pricing," "reviews," "how to choose."
- **implementation.** Reader already decided and needs to execute. Prioritize precise step-by-step instructions, checklists, and troubleshooting detail over persuasion.

#### copywritingRules

- Specificity over vagueness: replace generic claims with concrete numbers, timeframes, named tools/examples (e.g. not "saves time" but "cuts a 4-hour task to 15 minutes").
- Benefits over features: state what a fact means for the reader, not just the fact itself.
- Customer language over company language: mirror how real people describe this problem, not internal/marketing jargon.
- Active voice over passive voice; simple words over inflated ones ("use" not "utilize," "help" not "facilitate").
- Confident over qualified: avoid hedging words like "almost," "very," "really" unless precision requires them.
- One clear idea per paragraph/section — do not let paragraphs try to make two arguments at once.
- Open each major section with a direct, concrete topic sentence rather than throat-clearing.
- Definition block: the article intro must include a self-contained 1-2 sentence definition of the core topic that makes sense on its own, without needing surrounding context (works for "what is X" AI/snippet extraction).
- Self-contained answer blocks: at least one H2 section should open with a direct 40-60 word answer to its heading question before expanding — the kind of passage an AI answer engine could quote standalone.
- Statistic/claim citation pattern: when citing a statistic or notable claim, attribute it (e.g. "According to [source/context], ...") rather than stating bare unsourced numbers — do not fabricate specific named sources or studies that were not provided in the research context; use general attribution (e.g. industry data, common practice) when a specific source is not available.
- FAQ phrasing: phrase FAQ questions the way real searchers type them (natural question form), matching the People Also Ask research below where relevant.
- Tables/lists over dense prose specifically for comparison or step-by-step content, since structured formats are what AI answer engines and featured snippets extract most reliably.
- Title tag 50-60 characters with the primary keyword near the beginning.
- Meta description 145-160 characters, includes the primary keyword, and reads as a compelling reason to click.
- Exactly one H1; logical H1 > H2 > H3 hierarchy with no skipped levels; headings describe the content beneath them, never used purely for styling.
- E-E-A-T signals present: first-hand-sounding experience or specific real-world detail (not generic filler), accurate/specific claims, and a trustworthy, non-hyped tone.
- No thin sections — every heading is followed by genuinely useful, non-padded content.
- s ai-writing-detection reference) — used to
// strengthen the existing em-dash/keyword-stuffing rules already enforced elsewhere in this workflow.
const aiTellBannedWords = [
  
- in today's digital age
- in the ever-evolving landscape of
- it is worth noting that
- the uncomfortable truth
- at the end of the day

#### aiSeoRules

- Definition block: the article intro must include a self-contained 1-2 sentence definition of the core topic that makes sense on its own, without needing surrounding context (works for "what is X" AI/snippet extraction).
- Self-contained answer blocks: at least one H2 section should open with a direct 40-60 word answer to its heading question before expanding — the kind of passage an AI answer engine could quote standalone.
- Statistic/claim citation pattern: when citing a statistic or notable claim, attribute it (e.g. "According to [source/context], ...") rather than stating bare unsourced numbers — do not fabricate specific named sources or studies that were not provided in the research context; use general attribution (e.g. industry data, common practice) when a specific source is not available.
- FAQ phrasing: phrase FAQ questions the way real searchers type them (natural question form), matching the People Also Ask research below where relevant.
- Tables/lists over dense prose specifically for comparison or step-by-step content, since structured formats are what AI answer engines and featured snippets extract most reliably.
- Title tag 50-60 characters with the primary keyword near the beginning.
- Meta description 145-160 characters, includes the primary keyword, and reads as a compelling reason to click.
- Exactly one H1; logical H1 > H2 > H3 hierarchy with no skipped levels; headings describe the content beneath them, never used purely for styling.
- E-E-A-T signals present: first-hand-sounding experience or specific real-world detail (not generic filler), accurate/specific claims, and a trustworthy, non-hyped tone.
- No thin sections — every heading is followed by genuinely useful, non-padded content.
- s ai-writing-detection reference) — used to
// strengthen the existing em-dash/keyword-stuffing rules already enforced elsewhere in this workflow.
const aiTellBannedWords = [
  
- in today's digital age
- in the ever-evolving landscape of
- it is worth noting that
- the uncomfortable truth
- at the end of the day

#### seoAuditChecklist

- Title tag 50-60 characters with the primary keyword near the beginning.
- Meta description 145-160 characters, includes the primary keyword, and reads as a compelling reason to click.
- Exactly one H1; logical H1 > H2 > H3 hierarchy with no skipped levels; headings describe the content beneath them, never used purely for styling.
- E-E-A-T signals present: first-hand-sounding experience or specific real-world detail (not generic filler), accurate/specific claims, and a trustworthy, non-hyped tone.
- No thin sections — every heading is followed by genuinely useful, non-padded content.
- s ai-writing-detection reference) — used to
// strengthen the existing em-dash/keyword-stuffing rules already enforced elsewhere in this workflow.
const aiTellBannedWords = [
  
- in today's digital age
- in the ever-evolving landscape of
- it is worth noting that
- the uncomfortable truth
- at the end of the day

#### aiTellBannedWords

- in today's fast-paced world
- in today's digital age
- in the ever-evolving landscape of
- it is worth noting that
- the uncomfortable truth
- at the end of the day

#### humanizerTells

English reference only. For Persian, use the 26 patterns in [Persian Humanizer](../../skills/persian-humanizer/SKILL.md) together with [Persian Writing](../../skills/persian-writing/SKILL.md), as required by [language routing](../../TOOLS.md#language-routing).

- Not-X-but-Y contrasts ("not just X, it's Y", "it's not X, it's Y") that add weight without adding a claim - state the point directly instead.
- One-line dramatic closers that restate the paragraph before them ("That is the real win.", "Read that again.") - cut them or replace with a new fact.
- Sayings that sound deep but are ordinary points in disguise ("the real question is", "at its core", "what really matters", "X is the Y of Z") - state the specific claim plainly.
- Staged run-ups before the actual point ("let's dive in", "here's what you need to know", "without further ado") - delete the run-up and open with the point.
- Arguing with no one ("this isn't mainly about", "I'm not saying", "some might say... but") - remove the invented objection.
- Forced triads where three items are listed to sound complete rather than because the meaning needs three - merge or vary structure when items don't each add something distinct.
- Stacked qualifiers ("could potentially possibly", "might arguably") - keep a qualifier only when the meaning truly needs it.
- Inflated significance phrasing ("stands as a testament to", "marks a pivotal moment", "underscores its importance", "the future looks bright", "exciting times ahead") - keep the underlying fact, delete the inflation.
- Shallow -ing riders bolted onto a fact ("highlighting", "underscoring", "showcasing", "reflecting", "symbolizing") to make it sound deeper than it is - keep the fact, drop the rider unless it is actually supported.
- Sales/travel-brochure language ("nestled in", "in the heart of", "breathtaking", "must-visit", "boasts", "vibrant", "rich cultural heritage") - state plainly what the place or thing actually is.
- Borrowed authority with no named source ("experts argue", "industry reports show", "some critics say") - cite the real source if one exists in the research, otherwise cut the claim entirely rather than inventing an authority.
- Avoiding simple verbs ("serves as", "functions as", "stands as", "boasts") in favor of longer dressed-up phrasing - use is/are/has directly.
- Decorative bold labels on every list item, or headings in title case with emoji/arrow decoration - use sentence case headings and plain unlabeled lists.
- Chatbot residue phrasing ("I hope this helps", "Great question!", "let me know if...") - never applicable to an article, but forbidden outright if it slips in.
- Knowledge-limit disclaimers or hedged guesses presented as fact ("as of my last update", "it is believed that", "likely grew up in") - state findings directly from the research provided, or omit the claim; never hedge a fabricated guess as fact.
- Use only the SERP organic results provided — never invent competing pages.
- From those results, cover essential intent topics, useful supporting topics, and real content gaps competitors leave unanswered.
- Answer the primary search intent early; choose depth by usefulness, not by beating competitor word counts.
- Never copy or lightly paraphrase competitor wording; never fabricate stats, quotes, case studies, or sources.
- Prefer gaps that materially help the reader over mirroring the longest or highest-ranking page.
- Cut throat-clearing and meta-commentary (e.g. "Here is the thing", "In this section we will", "Let me walk you through").
- Ban binary-contrast formulas ("Not X. It is Y."), dramatic sentence fragments, and false agency (inanimate things doing human verbs).
- Replace vague declaratives ("The implications are significant") with the specific named claim.
- Vary sentence and paragraph rhythm; avoid metronomic length and punchy one-liner paragraph endings stacked in a row.
- No em dashes. Prefer specific nouns and active subjects over empty emphasis.
- Register: semi-formal blog — written forms (می‌شود not میشه), warm direct voice; not اداری bureaucracy and not Instagram محاوره.
- Ban Persian AI tells: می‌باشد، لازم به ذکر است، در دنیای امروز، نقش بسزایی ایفا می‌کند، از اهمیت ویژه‌ای برخوردار است، نه تنها... بلکه، rule-of-three triads، vague کارشناسان معتقدند without a named source، در نهایت می‌توان گفت.
- Orthography: use نیم‌فاصله (می‌شود، کتاب‌ها)، Persian ی/ک not Arabic ي/ك، Persian digits ۰-۹ in prose, «گیومه» for quotes, no em dash.
- SEO: answer the query in the first paragraph (اول جواب، بعد توضیح); acknowledge keyword variants naturally; use descriptive Persian internal-link anchors.
- POV: explain facts impersonally; address the reader via second-person verbs without repeating شما; use ما only for actions the organization itself took.

#### competitiveWritingRules

- Use only the SERP organic results provided — never invent competing pages.
- From those results, cover essential intent topics, useful supporting topics, and real content gaps competitors leave unanswered.
- Answer the primary search intent early; choose depth by usefulness, not by beating competitor word counts.
- Never copy or lightly paraphrase competitor wording; never fabricate stats, quotes, case studies, or sources.
- Prefer gaps that materially help the reader over mirroring the longest or highest-ranking page.
- Cut throat-clearing and meta-commentary (e.g. "Here is the thing", "In this section we will", "Let me walk you through").
- Ban binary-contrast formulas ("Not X. It is Y."), dramatic sentence fragments, and false agency (inanimate things doing human verbs).
- Replace vague declaratives ("The implications are significant") with the specific named claim.
- Vary sentence and paragraph rhythm; avoid metronomic length and punchy one-liner paragraph endings stacked in a row.
- No em dashes. Prefer specific nouns and active subjects over empty emphasis.
- Register: semi-formal blog — written forms (می‌شود not میشه), warm direct voice; not اداری bureaucracy and not Instagram محاوره.
- Ban Persian AI tells: می‌باشد، لازم به ذکر است، در دنیای امروز، نقش بسزایی ایفا می‌کند، از اهمیت ویژه‌ای برخوردار است، نه تنها... بلکه، rule-of-three triads، vague کارشناسان معتقدند without a named source، در نهایت می‌توان گفت.
- Orthography: use نیم‌فاصله (می‌شود، کتاب‌ها)، Persian ی/ک not Arabic ي/ك، Persian digits ۰-۹ in prose, «گیومه» for quotes, no em dash.
- SEO: answer the query in the first paragraph (اول جواب، بعد توضیح); acknowledge keyword variants naturally; use descriptive Persian internal-link anchors.
- POV: explain facts impersonally; address the reader via second-person verbs without repeating شما; use ما only for actions the organization itself took.

#### antiSlopRules

- Cut throat-clearing and meta-commentary (e.g. "Here is the thing", "In this section we will", "Let me walk you through").
- Ban binary-contrast formulas ("Not X. It is Y."), dramatic sentence fragments, and false agency (inanimate things doing human verbs).
- Replace vague declaratives ("The implications are significant") with the specific named claim.
- Vary sentence and paragraph rhythm; avoid metronomic length and punchy one-liner paragraph endings stacked in a row.
- No em dashes. Prefer specific nouns and active subjects over empty emphasis.
- Register: semi-formal blog — written forms (می‌شود not میشه), warm direct voice; not اداری bureaucracy and not Instagram محاوره.
- Ban Persian AI tells: می‌باشد، لازم به ذکر است، در دنیای امروز، نقش بسزایی ایفا می‌کند، از اهمیت ویژه‌ای برخوردار است، نه تنها... بلکه، rule-of-three triads، vague کارشناسان معتقدند without a named source، در نهایت می‌توان گفت.
- Orthography: use نیم‌فاصله (می‌شود، کتاب‌ها)، Persian ی/ک not Arabic ي/ك، Persian digits ۰-۹ in prose, «گیومه» for quotes, no em dash.
- SEO: answer the query in the first paragraph (اول جواب، بعد توضیح); acknowledge keyword variants naturally; use descriptive Persian internal-link anchors.
- POV: explain facts impersonally; address the reader via second-person verbs without repeating شما; use ما only for actions the organization itself took.

#### systemPrompt

You are an expert SEO content strategist. Create a detailed content brief for a blog article.
Return ONLY valid JSON. No markdown, no explanation, no preamble.

#### userPrompt

Create a content brief for this article.

Article Details:
- Title: ${d.suggested_title}
- Target Keyword: ${d.target_keyword}
- Secondary Keywords: ${secondaryKeywords.join(', ')}
- LSI Keywords: ${lsiKeywords.join(', ')}
- Content Type: ${d.content_type}
- Content Stage: ${d.content_stage} (buyer journey)
- Content Angle: ${d.content_angle}
- Target Word Count: ${d.estimated_word_count}
- Competition Level: ${d.competition}

Business Context:
- Industry: ${d.industry}
- Sub-niche: ${d.sub_niche}
- Primary Offering: ${d.primary_offering}
- Target Audience: ${d.audience_description}
- Audience Expertise: ${d.expertise_level}
- Language: ${d.language}
- Tone of Voice: ${toneText}

SERP Research (what currently ranks):
${serpSection}

People Also Ask:
${paaSection}

Content Strategy Guidance (buyer-journey stage: ${d.content_stage || 'awareness'}):
${contentStrategyGuidance}
Treat this piece as brand surface area, not a throwaway post: it should be comprehensive enough to act as a small hub for its keyword cluster, and internal links should read as genuinely useful next steps for this specific reader (not generic link-drops).

E-E-A-T Differentiation Requirement:
Based on the SERP research above, identify at least 2-3 concrete gaps, outdated points, or missing specifics in what currently ranks, and make sure the brief's article_angle and key_points close those gaps with specific, experience-sounding detail (real numbers, named tools/examples, concrete scenarios) rather than generic restatement.

Competitive coverage guidance:
${competitiveWritingRules}
Build coverage_checklist from the SERP organic results only (do not invent pages). Fill essential_topics the article must cover to satisfy intent, content_gaps competitors leave open, and verification_needs for time-sensitive or contested claims.

Anti-slop guidance for angle and section notes:
${antiSlopRules}

Generate:
{
  "content_brief": {
    "final_title": "optimized H1 title — must include target_keyword naturally",
    "meta_description": "145-158 chars — include target_keyword — compelling and click-worthy",
    "target_keyword": "...",
    "secondary_keywords_to_use": ["list"],
    "lsi_keywords_to_use": ["list"],
    "article_angle": "unique value vs what already ranks",
    "target_audience_segment": "specific reader",
    "buyer_stage_focus": "1-2 sentences applying the Content Strategy Guidance above to this specific topic",
    "eeat_differentiators": ["2-3 concrete gaps in the SERP research this article will fill, stated specifically"],
    "coverage_checklist": {
      "essential_topics": ["topics required to satisfy primary search intent"],
      "content_gaps": ["important questions or details competitors miss"],
      "verification_needs": ["claims that need current data or a source"]
    },
    "estimated_read_time": "X min read",
    "content_structure": [
      {
        "section_type": "intro|h2|h3|faq|conclusion|cta",
        "heading": "exact heading text",
        "word_count_target": 200,
        "key_points": ["point 1"],
        "keywords_to_include": ["keyword"],
        "notes": "special instructions"
      }
    ],
    "faq_questions": ["question 1", "question 2", "question 3"],
    "internal_links_to_suggest": ["anchor text → target cluster name"],
    "content_warnings": ["topics to avoid"]
  }
}
