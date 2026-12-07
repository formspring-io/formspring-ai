---
description: Build a Formspring link-in-bio page from chat, reusing your short links; nothing goes public without confirmation.
disable-model-invocation: true
---

# Create a Formspring link-in-bio page

Prerequisites: MCP `formspring` connected; `bio:read`, `bio:write`; reusing short links needs `links:read`.

## Steps

1. Collect: display name, headline, short bio, preferred handle, and the links to show (with labels).
2. `list-links-tool` with `{search}` or no arguments — match the links to existing Formspring short links so clicks keep their analytics. Show which links will reuse a short link and which will be plain URLs.
3. Show the plan (profile fields, block order, theme idea) and wait for my go-ahead before creating anything.
4. `create-bio-page-tool` with `{display_name, headline, bio, handle}`. New pages start unpublished. Note the page `id`.
5. For each link, `add-bio-block-tool` with `{bio_page_id, type: "link", label, link_id}` for a short link, or `{bio_page_id, type: "link", label, url}` otherwise. Add a `header`, `social` or `text` block only when I asked for one.
6. `update-bio-page-tool` with `{id, theme}` or `{id, seo}` for look and SEO title / description, if wanted.
7. `get-bio-page-tool` with `{id}` — summarize the page: handle, blocks in order, theme.
8. Ask whether to publish. Only after I explicitly confirm, call `update-bio-page-tool` with `{id, is_published: true}` and return the public URL.

Do not set `is_published: true` or change the `handle` of an already published page until I confirm.
