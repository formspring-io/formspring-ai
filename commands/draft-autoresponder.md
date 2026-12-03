---
description: Draft and test a Formspring form autoresponder before saving.
disable-model-invocation: true
---

# Draft and test a Formspring autoresponder

Prerequisites: MCP `formspring` connected; `forms:read`, `forms:write`, `forms:test-email`.

## Steps

1. `get-form-tool` for the target form; read current autoresponder and allowed placeholders.
2. Draft copy aligned with brand tone; only use placeholders the form supports.
3. `send-test-autoresponder-tool` to the account email — **do not** `update-form-tool` until the user approves the test.
4. After approval, `update-form-tool` with autoresponder settings.

Use the `draft-autoresponder` MCP prompt when available.
