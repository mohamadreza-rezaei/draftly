# Delivery after approval

Called from [templates/instructions/orchestrator.md](orchestrator.md). Run this only after the owner approves the exact draft in their own words. There is no JSON workflow.

Create or update a draft. Do not flip a live post to published on your own.

1. Convert the approved Markdown to HTML.
2. Replace internal-link placeholders with slugs that are already published for this workspace. Leave a count of links you could not resolve. Do not invent URLs.
3. Send the draft through the one connector the owner already configured:
   - WordPress: create or update a draft post. Upload media only when the article has images and the connector can take them.
   - Shopify, Webflow, or Ghost: create a draft item when that connector exists.
   - A custom webhook: POST the draft to the URL the owner saved for their own site.
   - HTML only: return the article. Do not call a CMS.
4. If the connector is missing, or the call fails, hand the HTML and the Markdown back. Record the error on `agent_events`. Do not retry through a second channel.
5. On success, set `pieces.status` to `published`, and write `published_url` and `published_at`, only for the row created in this run.

Do not put a CMS password, API key, or token in the draft, the chat, or the database text columns. The host keeps those outside this repository.
