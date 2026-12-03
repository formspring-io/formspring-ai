---
description: Run the Formspring MCP connection check (list forms, team, plan, sample submissions).
---

# Verify Formspring MCP setup

Prerequisites: MCP server `formspring` connected and token configured (`FORMSPRING_TOKEN` or `formspring_token`).

Execute this workflow end-to-end using MCP tools only:

You are connected to Formspring through MCP. Run this setup check without asking me to click anything in the dashboard:

1. Call `list-forms-tool`. If the tool is missing or returns 401/403, stop and tell me which ability is required.
2. Call `get-team-tool` and `get-plan-tool` so I know which workspace and plan you see.
3. Pick the busiest form: for each form from step 1, call `get-form-stats-tool` (or use stats from list if available), then choose the form with the highest submission count in the last 30 days.
4. On that form, call `list-submissions-tool` with a limit of 5 (newest first). Present a markdown table: received time, category (or "uncategorized"), and a one-line summary of the payload.
5. End with one sentence: "MCP setup looks good" or explain exactly what failed.

Rules: use only MCP tool results — do not invent forms or submissions. Contact-style **forms** use `list-forms-tool` / `create-form-tool`; multi-screen **surveys** use `list-surveys-tool` / `create-survey-tool` — never cross those tools.
