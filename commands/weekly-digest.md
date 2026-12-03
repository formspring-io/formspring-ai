---
description: Summarize Formspring form activity and insights for the past week.
disable-model-invocation: true
---

# Formspring weekly digest brief

Prerequisites: MCP `formspring` connected; `forms:read`, `submissions:read`, `insights:read` (insights Pro+).

## Steps

1. `list-forms-tool` — identify busiest form(s) via `get-form-stats-tool` (30-day).
2. For key forms: `list-submissions-tool` (recent inbox), optional `get-ai-insights-tool`.
3. Produce markdown: headline metric, spam ratio trend, top themes, one outlier, recommended actions.
4. Do not mutate data unless the user asks.

Use `summarize-week` or `weekly-digest-brief` MCP prompts when available.
