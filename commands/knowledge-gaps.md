---
description: Find Formspring help center search gaps and draft the missing articles (drafts only, after confirmation).
---

# Formspring knowledge gaps

Prerequisites: MCP `formspring` connected; `knowledge:read`; creating drafts needs `knowledge:write`. The knowledge base needs the Scale plan; if the tools are missing, explain the upgrade and stop.

Find what my help center is missing using MCP tools only:

1. `list-help-centers-tool` — table: name, slug, article count. If there are several, ask which one (default: the first).
2. `list-knowledge-search-gaps-tool` with `{help_center, days: 30}` — searches that found no article, most asked first, and how many led to a message to the team.
3. `get-knowledge-insights-tool` with `{help_center, days: 30}` — searches with no result, article helpfulness, AI answer outcomes. Note articles readers found unhelpful.
4. `search-knowledge-articles-tool` with `q` for each top gap, to check whether an existing article should be updated instead of writing a new one.
5. Propose up to 5 articles: for each, new or update, title, the gap queries it answers, a short outline, and (for updates) the existing article id.
6. After I pick which ones, write the full draft in chat for review first.

Only after I explicitly confirm a draft, call `create-knowledge-article-tool` with `{help_center, title, body, excerpt, status: "draft"}` (or `update-knowledge-article-tool` for an update). Never set `status: "published"` unless I explicitly ask to publish that article.
