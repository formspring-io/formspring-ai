# Formspring agent plugins

Official **Cursor** and **Claude Code** plugins that connect your AI assistant to [Formspring](https://formspring.io) through the hosted MCP server.

Work with every Formspring product — forms, surveys, funnels, short links, automations, bookings, feedback boards, knowledge base, link-in-bio pages, polls, and the Response Desk, plus Contacts (CRM) and agency mode. Triage submissions, audit webhooks, and run packaged workflows without leaving the editor.

## Install

### 1. Sign in (device authorization — recommended)

No manual token copy. From this repo:

```bash
./scripts/device-auth.sh cursor
# or: ./scripts/device-auth.sh claude-code
```

Without a client key the script detects Claude Code or Cursor from its environment (or uses `FORMSPRING_DEVICE_CLIENT`); if it can't tell, it stops and lists the valid keys.

Opens [formspring.io/mcp/device](https://formspring.io/mcp/device) in your browser; after you approve, the script prints `export FORMSPRING_TOKEN=...`.

In Claude Code you can also run **`/formspring:login`** (plugin command).

**Cursor:** add the export to your shell profile, then reload the window.

**Claude Code plugin:** paste the token value (without `export FORMSPRING_TOKEN=`) into the plugin's `formspring_token` setting. The plugin reads only that setting; exporting `FORMSPRING_TOKEN` is not enough. The env var is for Cursor and for manual (non-plugin) setups.

Docs: [Device authorization](https://formspring.io/docs/mcp/device-authorization)

### 2. Or mint a token manually

- **Wizard:** [formspring.io/mcp/setup](https://formspring.io/mcp/setup) — browser connect, device approval, or copy/paste config; includes **setup prompts** you can paste into any agent.
- **API tokens page:** [formspring.io/user/api-tokens](https://formspring.io/user/api-tokens)

### 3. Claude Code

```text
/plugin marketplace add https://github.com/formspring-io/formspring-ai
/plugin install formspring@formspring
```

Enable the plugin and complete the `formspring_token` prompt (or run `/formspring:login` first). Run `/mcp` to confirm `formspring` is connected.

**Dev:** `claude --plugin-dir /path/to/formspring-ai` then `/reload-plugins`.

**Slash commands** (every Formspring product has at least one):

| Product | Commands |
| --- | --- |
| Setup | `/formspring:login`, `/formspring:verify-setup`, `/formspring:integration-brief` |
| Forms | `/formspring:create-form`, `/formspring:inbox-snapshot`, `/formspring:weekly-digest`, `/formspring:triage-spam`, `/formspring:draft-autoresponder` |
| Webhooks | `/formspring:webhook-health`, `/formspring:audit-webhooks` |
| Surveys | `/formspring:create-survey` |
| Funnels | `/formspring:create-funnel`, `/formspring:funnel-conversion-review` |
| Links | `/formspring:create-link`, `/formspring:link-traffic-snapshot` |
| Automations | `/formspring:automation-health` |
| Bookings | `/formspring:create-booking-page` |
| Feedback | `/formspring:feedback-triage` |
| Knowledge base | `/formspring:knowledge-gaps` |
| Link-in-bio | `/formspring:create-bio-page` |
| Polls | `/formspring:create-poll` |
| Response Desk | `/formspring:desk-snapshot` |
| Contacts (CRM) | `/formspring:contact-360 <email or name>` |
| Agency mode | `/formspring:agency-snapshot` |

Commands that change or publish anything show a plan first and wait for your confirmation.

### 4. Cursor

- **Marketplace:** search **Formspring** in the Cursor marketplace, or
- **Team marketplace:** Dashboard → Settings → Plugins → Import `https://github.com/formspring-io/formspring-ai`
- **Local dev:** symlink this repo to `~/.cursor/plugins/local/formspring` and reload the window.

Export `FORMSPRING_TOKEN`, then **Settings → MCP** → enable `formspring`.

Skills appear under **Settings → Rules** (Agent Decides). Optional rule: `formspring-product-routing` (Always if you want strict routing).

### 5. Other agents (OpenClaw, Hermes, VS Code, ChatGPT, …)

Use the same MCP URL and device flow. Install snippets and client keys are on [formspring.io/mcp](https://formspring.io/mcp); server capabilities are in the [MCP docs](https://formspring.io/docs/mcp/overview).

### 6. Manual MCP only (no plugin)

Never commit a real token. Each client expands environment variables with its own syntax, so use the snippet for your client.

**Cursor:** merge [`mcp.json`](mcp.json) into `.cursor/mcp.json`. It uses Cursor's `${env:FORMSPRING_TOKEN}` syntax, so export `FORMSPRING_TOKEN` before starting Cursor.

**Claude Code:** export `FORMSPRING_TOKEN`, then add the server (your shell expands the token):

```bash
claude mcp add --transport http formspring https://formspring.io/mcp-server --header "Authorization: Bearer $FORMSPRING_TOKEN"
```

Or add it to a project `.mcp.json` or `~/.claude.json` yourself. Claude Code expands `${FORMSPRING_TOKEN}` (no `env:` prefix) when it starts:

```json
{
  "mcpServers": {
    "formspring": {
      "type": "http",
      "url": "https://formspring.io/mcp-server",
      "headers": {
        "Authorization": "Bearer ${FORMSPRING_TOKEN}"
      }
    }
  }
}
```

This repo's [`.mcp.json`](.mcp.json) is the Claude Code plugin's own config. Its `${user_config.formspring_token}` only resolves inside the installed plugin, so don't copy it into a project.

### 7. Verify

Run **`/formspring:verify-setup`** in Claude Code, or in chat:

> List my forms.

You should see workspace forms via MCP. For a full connection check (team, plan, sample submissions), use the verify setup command or the first prompt on [formspring.io/mcp/setup](https://formspring.io/mcp/setup).

## What's included

| Piece | Purpose |
| --- | --- |
| `mcp.json` / `.mcp.json` | Remote MCP server + auth (Cursor / Claude Code plugin) |
| `skills/` | Routing for all 11 products (forms, surveys, funnels, links, automations, bookings, feedback, knowledge, link-in-bio, polls, Response Desk) + templates + setup flow |
| `commands/` | Slash workflows (login, verify, inbox, webhooks, create, …) |
| `prompts/` | Setup prompt text (synced with app wizard) |
| `agents/` | Triage, webhooks, funnels, form drafting |
| `rules/` | Cursor product-routing rule (`.mdc`), same 11 products |
| `scripts/device-auth.sh` | Browser sign-in for plugins |

Server capabilities (tools, resources, prompts): [formspring.io/docs/mcp/overview](https://formspring.io/docs/mcp/overview)

## Development

This repository contains **no application code** — only agent packaging. The MCP server runs on Formspring infrastructure.

```bash
./scripts/check-no-secrets.sh
./scripts/check-docs.sh
claude plugin validate . --strict   # when Claude Code CLI is installed
```

See [PUBLISHING.md](PUBLISHING.md) for marketplace submission checklists.

## Privacy

Privacy policy: [formspring.io/privacy](https://formspring.io/privacy)

## License

MIT — see [LICENSE](LICENSE).
