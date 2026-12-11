# Draftly v3 — Supabase and Vercel cutover

Completed on 2026-12-11. The v1 agent and v2 board plans describe earlier stages of the project.

## Implemented

- Bound the agent's PostgreSQL writer to one workspace. Added append-only profile revisions, complete SEO plan versions, immutable draft snapshots, and approval and handback by exact version.
- Migrated the local Draftly schema and all 158 source rows across 10 tables into the owner-designated Supabase project. Verified counts and checksums over the original fields. The migrated data provides one active SEO plan with 12 rows.
- Configured the agent's startup check to verify Supabase TLS, schema readiness, and scoped access. Configured the local and deployed boards to use a separate read-only PostgreSQL login.
- Added the board's owner gate and private cache behavior. Supplied the Supabase session pooler URL, the root certificate, and a board owner credential in Vercel production settings. Verified that the homepage and active plan render at [draftly.looply.one](https://draftly.looply.one/fa) after owner sign-in.

The setup commands and migration record are in [Supabase setup](supabase.md). The next work is the [v3.1 pilot](plan-v3-1-host-pilot.md).
