---
description: Response Desk snapshot - open, unassigned and overdue threads plus suggested replies (read-only until you confirm writes).
---

# Formspring Response Desk snapshot

Prerequisites: MCP `formspring` connected; `desk:read`. Replying needs `desk:reply`; assigning and resolving need `desk:assign`. The Response Desk needs the Scale plan; if the tools are missing, explain the upgrade and stop.

Produce a Response Desk snapshot for my team using MCP tools only:

1. `get-desk-live-board-tool` (no arguments) — open now, unattended, unassigned, waiting and overdue counts, plus each teammate's availability and open load.
2. `list-desk-threads-tool` three times, `limit: 20` each: `{view: "overdue", sort: "longest_waiting"}`, `{view: "unassigned", sort: "longest_waiting"}`, `{status: "open", sort: "priority"}`. Table per view: subject, customer, channel, priority, waiting since, assignee.
3. `get-desk-analytics-tool` with `{days: 7}` — volume, first reply and resolution times, goal attainment. One line on the trend.
4. Pick the 3 threads that most need an answer (overdue first, then urgent / high priority). For each, `get-desk-thread-tool` with `{thread_id}` (this marks the thread read for me, as in the app) and draft a reply **in chat only**. Suggest an assignee from the live board for unassigned ones.
5. List the follow-ups as exact calls: `reply-desk-thread-tool` `{thread_id, body, expected_revision}` (the `revision` from `get-desk-thread-tool`), `assign-desk-thread-tool` `{thread_id, assignee_id}`, `resolve-desk-thread-tool` `{thread_id}`.

Do not call `reply-desk-thread-tool`, `assign-desk-thread-tool`, `resolve-desk-thread-tool`, `run-desk-macro-tool` or any other write tool until I explicitly confirm. A reply is sent to the customer by email.
