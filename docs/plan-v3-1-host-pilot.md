# Draftly v3.1 — Direct Supabase Setup and Two-Week Pilot

## Summary

Use the existing Supabase database and read-only Vercel board as the v3 baseline. Make direct Supabase onboarding clear for new agents, test it in Codex or Grok Build and in hosted Grok Bot, and verify that one source brief can feed multiple formats on the same platform. The completed cutover has its own [v3 record](plan-v3-supabase-cutover.md).

## Implementation

1. Guide new agents through Supabase setup. Inspect the owner-designated project's Draftly schema and migration state. If setup is needed, identify the project and ask the owner to authorize initialization there. Apply the pending repository migrations with official Supabase tooling, create the intended workspace if absent, and bind a dedicated writer. Verify the schema and reuse an existing workspace and its data when current.
2. Run `./scripts/agent.sh --check` before content work. Use Codex, Grok Build, or the hosted Grok Bot runtime with direct PostgreSQL and protected credentials. If the connection is missing, ask the owner to connect Supabase. If the host cannot supply the writer or run the check, record the exact blocker and continue the pilot on a working host. Administrative credentials are for initialization. Every content run uses the scoped writer.
3. Add a nullable `content_format` to adaptations, grant the writer permission to set it, and display it beside the platform. Keep older adaptations readable. Save one adaptation per platform and requested format beneath one source brief and one registered draft version. Test an Instagram Reel script, Instagram Story outline, LinkedIn educational post, X short post, and YouTube Shorts script. Keep the date-sorted calendar table.

## Acceptance and pilot

- Onboarding. Test a fresh schema and an existing migrated workspace. Verify that initialization creates the schema and bound writer. Verify that reconnecting preserves data and a missing connection prompts setup before any write.
- Writing. In each working host, run one direct, SEO, and social job. Direct creates no SEO rows. SEO reuses an active plan. Approval targets the exact version shown.
- Calendar and shared source. Verify three confirmed slots in date order. Verify a pack has one source ID, five labeled adaptations, two distinct Instagram formats, one version ID, and an X post within the test cap.
- Two-week decision. Track factual corrections, Persian tone edits, format misses, connection failures, and time to an acceptable draft. Prioritize recurring issues for v4.
- First action. Paste the calendar prompt into the existing Codex Draftly session. [Pilot prompts and tracking](../evals/v3-1-pilot.md)
