---
description: Triage a Formspring feedback board - pending moderation, duplicates, top requests (read-only until you confirm changes).
---

# Formspring feedback triage

Prerequisites: MCP `formspring` connected; `feedback:read`; the moderation inbox, approve / reject and status changes need `feedback:moderate`; merging needs `feedback:write`. Feedback boards need a Pro or Team plan; if the tools are missing, explain the upgrade and stop.

Triage my Formspring feedback using MCP tools only:

1. `list-feedback-boards-tool` with `tab: "active"` — table: name, `public_id`. If there are several boards, ask which one (default: the first).
2. `list-feedback-inbox-tool` with `{board_public_id}` — ideas and comments waiting for moderation. For each pending idea, recommend approve or reject with a one-line reason (spam, off-topic, duplicate, abusive).
3. `list-feedback-posts-tool` with `{board_public_id, limit: 200}` — find likely duplicates (same request in different words). Propose merges as source -> target, keeping the idea with more votes as the target.
4. `list-feedback-prioritization-tool` with `{board_public_id}` — the top 10 ideas by priority score with range and confidence. Suggest status changes for the top ideas (for example planned or in progress).
5. Output one plan with the exact calls: `approve-feedback-post-tool` / `reject-feedback-post-tool` `{board_public_id, post_public_id}`, `merge-feedback-posts-tool` `{board_public_id, post_public_id, target_public_id}`, `update-feedback-post-status-tool` `{board_public_id, post_public_id, status_slug}`.

Do not call `approve-feedback-post-tool`, `reject-feedback-post-tool`, `merge-feedback-posts-tool`, `update-feedback-post-status-tool` or any other write tool until I explicitly confirm the plan. Approved ideas and status changes are visible on the public board.
