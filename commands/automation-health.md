---
description: Audit Formspring automation health and failed runs across the workspace (read-only until you confirm replays).
---

# Formspring automation health

Prerequisites: MCP `formspring` connected; `automations:read`. Replays need `automations:run`; enabling needs `automations:write`.

Audit my Formspring automations using MCP tools only:

1. `list-team-automations-tool` (no arguments) — markdown table: name, `id`, target (form / survey / funnel / booking page), active (yes/no), 7-day runs, 7-day failures. For the run order on a single target, `list-automations-tool` with that target (`form_id`, `survey_id`, `funnel_id` or `booking_page_id`).
2. For every automation with failures, `list-automation-runs-tool` with `{automation_id, status: "failed"}` (cap at 10 runs each). Also note runs in `needs_review` or `paused_limit`.
3. For the newest failed run of each automation, `get-automation-run-tool` with `{automation_id, run_id}` and read the failing step (kind, attempt, error).
4. Sort worst-first. For each failing automation, explain the likely root cause in plain language and suggest one fix (step config, destination credentials, limits, or trigger). Flag active automations that have not run in 7 days and inactive ones that look intended to be on.
5. Propose the follow-up calls, each with its arguments: `replay-automation-run-tool` `{automation_id, run_id}` for runs worth retrying after the fix, `enable-automation-tool` `{automation_id}` for automations to switch on.

Do not call `replay-automation-run-tool`, `enable-automation-tool`, `update-automation-tool` or any other write tool until I explicitly confirm after you show the plan.
