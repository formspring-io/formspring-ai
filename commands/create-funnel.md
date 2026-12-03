---
description: Create a Formspring funnel from a template or blank (Pro+).
disable-model-invocation: true
---

# Create a Formspring funnel

Prerequisites: MCP `formspring` connected; **Pro+** plan; token has `funnels:read` and `funnels:write`.

## Steps

1. Clarify goal (lead gen, quiz, booking, etc.).
2. `list-templates-tool` with `product: funnel` — review `vertical_tags` and `blocks_required`.
3. `create-funnel-tool` with `template` (recommended) or blank `name` for empty funnel.
4. Return `edit_url`, `screens_count`, `blocks_count`, and `next_step` from the tool JSON.
5. `publish-funnel-tool` when the user wants traffic on `/u/{slug}`.
6. Optional: `set-logic-tool`, `set-score-tool`, `set-pixel-tool`, `set-capi-token-tool` for advanced setup.

Use `funnel-conversion-review` after the funnel has traffic.
