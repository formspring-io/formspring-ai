---
description: Audit Formspring webhook deliveries and recommend fixes (Pro+).
disable-model-invocation: true
---

# Audit Formspring webhooks

Prerequisites: MCP `formspring` connected; **Pro+** for webhooks; `webhooks:read`.

## Steps

1. `list-forms-tool` (or target form from user).
2. Per form: `list-webhooks-tool`, then `list-webhook-deliveries-tool` for unhealthy endpoints.
3. Bucket failures by HTTP status and recency.
4. Recommend fixes (URL, TLS, timeout, payload). Offer `replay-webhook-delivery-tool` only after user confirms.

Use the `audit-webhooks` MCP prompt when available.
