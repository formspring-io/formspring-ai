---
name: formspring
description: Use when working with Formspring (formspring.io) via MCP — forms, surveys, funnels, short links/QR, automations, booking pages and appointments, feedback boards/roadmap/changelog, knowledge base/help center articles, link-in-bio pages, polls and live poll events/audience Q&A, Response Desk/help desk threads, macros and labels, contacts/CRM (contact lookup, timeline, follow-ups, duplicates), agency mode (client portal, approvals, client reports), submissions, webhooks, AI insights. Triggers on Formspring, MCP formspring server, create form/survey/funnel/booking page/feedback board/help center article/bio page/poll from chat, list submissions or appointments or desk threads, what do we know about a contact, who to follow up with, merge duplicate contacts, pending client approvals, send a client report, publish, device login, verify MCP setup.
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

One row per Formspring product. Start with the listed tool (or run the product's slash command); never build one product with another product's tool. Minimum calls list required arguments only; see [products.md](products.md) for follow-up tools.

| Product | User wants | Start with | Minimum call | Not | Command |
| --- | --- | --- | --- | --- | --- |
| `forms` | Contact / lead form (one screen) | `create-form-tool` | `{name}` or `{template}` | `create-survey-tool` | `/formspring:create-form`, `/formspring:inbox-snapshot` |
| `surveys` | Multi-screen survey, quiz, NPS | `create-survey-tool` | `{name}` | `create-form-tool` | `/formspring:create-survey` |
| `funnels` | Multi-step funnel, quiz funnel, lead gen | `create-funnel-tool` | `{name}` or `{template}` | `create-form-tool` | `/formspring:create-funnel`, `/formspring:funnel-conversion-review` |
| `links` | Short link / QR code | `create-link-tool` | `{target_url}` | `create-bio-page-tool` | `/formspring:create-link`, `/formspring:link-traffic-snapshot` |
| `automations` | Run steps on a submission, booking or workspace event | `create-automation-tool`, `list-automation-runs-tool` | `{name, form_id}` or `{name, target_type: "workspace"}`; runs: `{automation_id}` | — | `/formspring:automation-health` |
| `bookings` | Booking / scheduling page, appointments | `create-booking-page-tool`, `list-booking-pages-tool`, `list-booking-appointments-tool` | `{title, duration_minutes}`; lists take no required args | `create-form-tool`, `create-link-tool` | `/formspring:create-booking-page` |
| `feedback` | Feedback board, ideas portal, roadmap, changelog | `create-feedback-board-tool`, `create-feedback-post-tool`, `list-feedback-inbox-tool` | `{name}`; post: `{board_public_id, title}`; inbox: `{board_public_id}` | `create-form-tool`, `create-poll-tool` | `/formspring:feedback-triage` |
| `knowledge` | Knowledge base, help center, help articles | `create-help-center-tool`, `create-knowledge-collection-tool`, `create-knowledge-article-tool` | center / collection: `{name}`; article: no required args (pass `title`, `body`) | `create-form-tool` | `/formspring:knowledge-gaps` |
| `link-in-bio` | Link-in-bio profile page | `create-bio-page-tool`, `list-bio-pages-tool` | no required args | `create-link-tool`, `create-form-tool` | `/formspring:create-bio-page` |
| `polls` | Single-question poll; live poll event with join code, Q&A | `create-poll-tool`, `create-poll-event-tool` | `{name}` (both) | `create-form-tool`, `create-survey-tool` | `/formspring:create-poll` |
| `response-desk` | Response Desk / help desk threads, macros, labels | `list-desk-threads-tool`, `list-desk-macros-tool`, `list-desk-labels-tool` | no required args; run a macro: `run-desk-macro-tool` `{thread_id, macro_id}` | `list-submissions-tool` | `/formspring:desk-snapshot` |

## Contacts and agency (workspace capabilities)

Not separate products: every form, survey, funnel, booking and poll submission lands in **Contacts** (the CRM), and **agency mode** runs client workspaces, the client portal, approvals and client reports. Route here when the user says contact, lead, CRM, customer record, follow-up, task, duplicate, merge, timeline, consent (`contacts`) or agency, client, client workspace, portal, approval, client report (`agency`). Look up ids with the list tools; never guess them.

| Area | User wants | Start with | Minimum call | Not | Command |
| --- | --- | --- | --- | --- | --- |
| `contacts` | Who a person is, their history, notes, follow-ups, duplicates; CRM records | `list-contacts-tool`, `get-contact-tool`, `list-contact-timeline-tool`, `list-tasks-tool`, `list-contact-duplicates-tool` | search: `{q}` (email, name, company); contact: `{contact_id}`; follow-up: `create-contact-follow-up-tool` `{contact_id, days}`; merge: `merge-contacts-tool` `{contact_id, duplicate_ids}` | `list-submissions-tool` | `/formspring:contact-360` |
| `agency` | Client overview, portal clients, approvals, client reports | `get-agency-settings-tool`, `get-agency-overview-tool`, `list-portal-clients-tool`, `list-approval-requests-tool`, `list-client-report-schedules-tool` | no required args; report: `get-client-report-tool` `{client_id}`; send now: `send-client-report-now-tool` `{schedule_id}`; decide: `approve-approval-request-tool` `{approval_request_id}` | `list-forms-tool` | `/formspring:agency-snapshot` |

- **Contacts** need a Pro, Team or Scale plan and `contacts:read` / `contacts:write`. Custom CRM objects: `list-crm-objects-tool`, `list-crm-records-tool`, `search-crm-records-tool`, `create-crm-record-tool`. Docs: [Contacts](https://formspring.io/docs/contacts/overview), [timeline and notes](https://formspring.io/docs/contacts/timeline-and-notes), [tasks and follow-ups](https://formspring.io/docs/contacts/tasks-and-follow-ups), [duplicates and merging](https://formspring.io/docs/contacts/duplicates-and-merging), [notes and consent](https://formspring.io/docs/contacts/notes-and-consent).
- **Agency** tools need a Team or Scale plan and `agency:read` / `agency:write`; approval requests need `approvals:read` / `approvals:write`. If `get-agency-settings-tool` returns `is_agency: false`, agency mode is off: point the user to [agency docs](https://formspring.io/docs/agency/overview) and never call `set-agency-mode-tool` unless they ask. `list-client-approvals-tool`, `approve-client-deployment-tool` and `reject-client-deployment-tool` work only with a client workspace token. Docs: [client accounts](https://formspring.io/docs/agency/client-accounts), [client portal](https://formspring.io/docs/agency/client-portal).
- **Plan gate:** on a plan without the feature the tools are missing from `tools/list` and calling one fails as an unknown tool; agency tools can also return `{locked: true, feature: "agency", plan}`. Tell the user which plan unlocks it (Contacts: Pro; agency: Team) instead of retrying.
- Merging, approving, sending a client report, adding a note or follow-up and changing consent are writes: show the exact call and wait for the user to confirm it.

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

1. `list-templates-tool` with `product`: `form`, `survey`, `funnel`, or `poll`.
2. Pick a `key` (or recommend one to the user).
3. `create-form-tool` / `create-survey-tool` / `create-funnel-tool` / `create-poll-tool` with `template` set to that key.
4. `publish-form-tool` / `publish-survey-tool` / `publish-funnel-tool` / `publish-poll-tool` when the user wants it live.

Funnel templates hydrate screens and blocks; forms and surveys hydrate fields and theme.

## Token abilities (starter set)

Read + triage on any plan:

`forms:read`, `submissions:read`, `submissions:write`, `links:read`, `automations:read`

Add per product when the user needs it:

- Forms: `forms:write`; webhooks: `webhooks:read` / `webhooks:write`
- Surveys: `surveys:read`, `surveys:write`
- Funnels: `funnels:read`, `funnels:write`, `funnels:publish`
- Links: `links:write`, `links:analytics:read`
- Automations: `automations:write`, `automations:run`
- Bookings: `bookings:read`, `bookings:write`, `bookings:publish`, `bookings:delete`
- Feedback: `feedback:read`, `feedback:write`, `feedback:moderate`, `feedback:publish`, `feedback:delete`
- Knowledge: `knowledge:read`, `knowledge:write`
- Link-in-bio: `bio:read`, `bio:write`, `bio:analytics:read`
- Polls: `polls:read`, `polls:write`, `polls:publish`, `polls:present`
- Response Desk: `desk:read`, `desk:reply`, `desk:assign`, `desk:admin`
- Contacts: `contacts:read`, `contacts:write`
- Agency: `agency:read`, `agency:write`; approvals: `approvals:read`, `approvals:write`
- AI insights: `insights:read`

Avoid `tokens:write` unless the user explicitly needs to mint tokens via MCP.

Device authorization and the setup wizard mint tokens with dashboard-safe defaults (all abilities except `tokens:write`).

## Plan visibility

`tools/list` only shows tools the workspace plan includes:

- **Free:** forms, links, link-in-bio and polls. Survey, funnel, booking, feedback, webhook, AI, knowledge, Response Desk, Contacts and agency tools are hidden. `list-templates-tool` for `survey` or `funnel` returns a plan error.
- **Pro / Team:** adds surveys, funnels, bookings, feedback, webhooks, AI insights and Contacts. **Team** also adds agency mode.
- **Scale:** adds the knowledge base (help centers) and the Response Desk.

Explain the upgrade; do not guess paid tools exist.

## After create

Return URLs and next steps from tool JSON (`public_url`, `edit_url`, `next_step`). For funnels, mention `add-screen-tool` / `add-block-tool` only if the user wants to customize beyond the template.

## Packaged MCP prompts

Prefer server prompts when the client exposes them: `draft-form`, `draft-survey`, `triage-spam`, `audit-webhooks`, `funnel-conversion-review`, `link-traffic-snapshot`, `automation-failure-audit`.

## Other clients

Install guides for OpenClaw, Hermes, VS Code, ChatGPT, and others: [formspring.io/mcp](https://formspring.io/mcp). This plugin targets **Cursor** and **Claude Code**; other clients use the same MCP URL and device flow with matching `client` keys.

## Reference

- Tool catalogue: https://formspring.io/docs/mcp/tools
- Device authorization: https://formspring.io/docs/mcp/device-authorization
