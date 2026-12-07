---
description: Create a Formspring poll from chat, publish only after confirmation, then check results.
disable-model-invocation: true
---

# Create a Formspring poll

Prerequisites: MCP `formspring` connected; `polls:read`, `polls:write`; publishing needs `polls:publish` (or `polls:write`).

## Steps

1. Collect: the question, answer options, results visibility (`after_vote`, `always`, `hidden`), one vote per visitor (yes/no), optional expiry.
2. Optional: `list-templates-tool` with `product: "poll"` and pick a `template` key.
3. `create-poll-tool` with `{name}` (plus `template`, `description` or `settings` such as `results_visibility`, `one_vote_per_visitor`). Note the `public_id`.
4. Set the question and options: `set-poll-document-tool` with `{poll_id, document}` (leave `publish` unset or `false`). For settings or expiry changes only, `update-poll-tool` with `{poll_id, settings}` or `{poll_id, expires_at}`.
5. Summarize: question, options, settings, expiry, preview / edit URL.
6. Ask whether to publish. Only after I explicitly confirm, call `publish-poll-tool` with `{poll_id}` and return the public vote URL.
7. Follow-up: `get-poll-results-tool` with `{poll_id}` for counts and percentages.

Do not call `publish-poll-tool` or pass `publish: true` to `set-poll-document-tool` until I confirm. For a live event with a join code and audience Q&A, use `create-poll-event-tool` instead.
