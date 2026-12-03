---
name: formspring
description: Use when working with Formspring (formspring.io) — creating forms, surveys, funnels, short links, automations, triaging submissions, webhooks, or AI insights via MCP. Triggers on Formspring, MCP formspring server, create form/survey/funnel from chat, list submissions, publish form, device login, verify MCP setup.
---

# Formspring agent skill

## Prerequisites

1. MCP server `formspring` is connected (`https://formspring.io/mcp-server`).
2. API token is configured:
   - **Recommended:** device authorization — `/formspring:login` (Claude Code) or `./scripts/device-auth.sh cursor|claude-code` from this plugin repo.
   - **Manual:** [MCP setup wizard](https://formspring.io/mcp/setup) or `FORMSPRING_TOKEN` / Claude `formspring_token`.

After login, run **`/formspring:verify-setup`** (or the verify prompt from the setup wizard) to confirm tools and list a sample inbox.

## Tool names

MCP tools are named `<action>-<thing>-tool` in kebab-case (`list-forms-tool`, `create-form-tool`, `replay-webhook-delivery-tool`). There are no snake_case variants. Your client may add a prefix: Claude Code shows `mcp__formspring__list-forms-tool` (or `mcp__plugin_formspring_formspring__list-forms-tool` when installed as a plugin). Call the name exactly as your client lists it.

## Product routing (never mix tools)

| User wants | Tool | Not |
| --- | --- | --- |
| Contact / lead form (one screen) | `create-form-tool` | `create-survey-tool` |
| Multi-screen survey, quiz, NPS | `create-survey-tool` | `create-form-tool` |
| Multi-step funnel, quiz funnel, lead gen | `create-funnel-tool` | `create-form-tool` |
| Short link / QR | `create-link-tool` | — |

## Setup prompts (slash commands)

| Goal | Command |
| --- | --- |
| Confirm MCP + workspace snapshot | `/formspring:verify-setup` |
| 7-day inbox on busiest form | `/formspring:inbox-snapshot` |
| Webhook delivery audit | `/formspring:webhook-health` |
| Spam triage + rule proposals | `/formspring:triage-spam` |
| Framework catalog + go-live checklist | `/formspring:integration-brief` |

Source copies: `prompts/` in this repo (synced with app `SetupPrompts`).

## Create from a starter template

1. `list-templates-tool` with `product`: `form`, `survey`, or `funnel`.
2. Pick a `key` (or recommend one to the user).
3. `create-form-tool` / `create-survey-tool` / `create-funnel-tool` with `template` set to that key.
4. `publish-form-tool` / `publish-survey-tool` / `publish-funnel-tool` when the user wants it live.

Funnel templates hydrate screens and blocks; forms and surveys hydrate fields and theme.

## Token abilities (starter set)

Read + triage on any plan:

`forms:read`, `submissions:read`, `submissions:write`, `links:read`, `automations:read`

Add when the user needs writes or Pro+ products:

- `forms:write`, `webhooks:read` / `webhooks:write` (Pro+)
- `surveys:read`, `surveys:write` (Pro+)
- `funnels:read`, `funnels:write`, `funnels:publish` (Pro+)
- `insights:read` (Pro+)

Avoid `tokens:write` unless the user explicitly needs to mint tokens via MCP.

Device authorization and the setup wizard mint tokens with dashboard-safe defaults (all abilities except `tokens:write`).

## Plan visibility

On **Free**, `tools/list` omits survey, funnel, webhook, and AI tools. `list-templates-tool` for `survey` or `funnel` returns a plan error. Explain upgrade; do not guess paid tools exist.

## After create

Return URLs and next steps from tool JSON (`public_url`, `edit_url`, `next_step`). For funnels, mention `add-screen-tool` / `add-block-tool` only if the user wants to customize beyond the template.

## Packaged MCP prompts

Prefer server prompts when the client exposes them: `draft-form`, `draft-survey`, `triage-spam`, `audit-webhooks`, `funnel-conversion-review`, `link-traffic-snapshot`, `automation-failure-audit`.

## Other clients

Install guides for OpenClaw, Hermes, VS Code, ChatGPT, and others: [formspring.io/mcp](https://formspring.io/mcp). This plugin targets **Cursor** and **Claude Code**; other clients use the same MCP URL and device flow with matching `client` keys.

## Reference

- Tool catalogue: https://formspring.io/docs/mcp/tools
- Device authorization: https://formspring.io/docs/mcp/device-authorization
