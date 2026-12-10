---
description: Agency snapshot - client overview, portal clients, pending approvals and client report schedules (read-only until you confirm each action).
---

# Formspring agency snapshot

Prerequisites: MCP `formspring` connected; `agency:read` (and `approvals:read` for approval requests). Approving or rejecting needs `approvals:write`; sending a report needs `agency:write`. Agency tools need a Team or Scale plan: on Free and Pro they are not in the tool list and calling one fails as an unknown tool, and a call can return `{locked: true, feature: "agency", plan}`. In that case tell me the plan that unlocks agency mode and stop. Portal clients and report sending are for workspace owners and admins only.

Produce an agency snapshot using MCP tools only (docs: https://formspring.io/docs/agency/overview):

1. `get-agency-settings-tool` (no arguments).
   - `is_agency: false`: say agency mode is off for this workspace, point me to https://formspring.io/docs/agency/overview and stop. Do not call `set-agency-mode-tool`.
   - `is_sub_account: true`: this is a client workspace. Skip to step 5 (client approvals) and name the agency from `parent_team`.
2. `get-agency-overview-tool` (no arguments) — one row per client: submissions, bookings, conversions, live assets, pending approvals, needs setup, integration health, last rollout. Show the table and the totals; flag clients with failing integrations or open setup items.
3. `list-portal-clients-tool` (no arguments) — portal clients grouped by lifecycle (invited, active, paused, archived): email, role, what is shared. Never ask for or show invite links.
4. `list-approval-requests-tool` with `{status: "pending"}` — requests editors sent to an approver (publish a form, delete a submission): id, what, who asked, when.
5. `list-client-approvals-tool` with `{pending_only: true}` — only works with a client workspace token; on an agency token it answers "Client approvals exist only inside a client workspace.", so note that and move on. Show bundle, version, the assets that would go live and what still needs setup.
6. `list-client-report-schedules-tool` (no arguments) — client, frequency, format, status, recipients (outside addresses still waiting for confirmation), `next_run_at`, `last_sent_at`, `last_result`. Sort by next send.
7. Summarise in 3-5 lines: clients that need attention, decisions waiting on someone, and reports going out next.

Offer the follow-ups as exact calls, one item at a time, and run each only after I explicitly confirm that item:

- `approve-approval-request-tool` / `reject-approval-request-tool` `{approval_request_id}` — approving carries the request out (publishes the form or deletes the submission).
- `approve-client-deployment-tool` / `reject-client-deployment-tool` `{deployment_id}` — approving puts the rollout's assets live; rejecting discards them.
- `send-client-report-now-tool` `{schedule_id}` — name the client and the recipients first; the report is emailed straight away.
- For a single client's numbers: `get-client-report-tool` `{client_id}` (read-only, last 30 days unless I give `from` / `to`).

Do not call `approve-approval-request-tool`, `reject-approval-request-tool`, `approve-client-deployment-tool`, `reject-client-deployment-tool`, `send-client-report-now-tool`, `invite-portal-client-tool`, `set-agency-mode-tool` or any other write tool until I explicitly confirm that specific item. One confirmation covers one item only.
