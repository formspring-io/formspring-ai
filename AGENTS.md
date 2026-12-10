# Formspring agent plugins

Packaging-only repo for Cursor and Claude Code. The hosted MCP server lives at `https://formspring.io/mcp-server`.

## Layout

- `.claude-plugin/` — Claude manifest + marketplace catalog
- `.cursor-plugin/` — Cursor manifest + marketplace catalog
- `skills/`, `commands/`, `agents/`, `hooks/`, `rules/` — shared components at repo root
- `prompts/` — setup wizard prompts (keep in sync with app `App\Mcp\SetupPrompts`)
- `scripts/device-auth.sh` — RFC 8628 device flow (`POST /mcp/device/session`, `/mcp/device/token`)
- `mcp.json` — Cursor / `${env:FORMSPRING_TOKEN}` (Cursor syntax only)
- `.mcp.json` — Claude Code plugin / HTTP + `${user_config.formspring_token}` (resolves only inside the installed plugin)

## Auth flow

1. User runs `/formspring:login` or `device-auth.sh <client_key>`.
2. Browser approves at `/mcp/device`; poll returns Sanctum PAT as `FORMSPRING_TOKEN`.
3. User runs `/formspring:verify-setup` to exercise MCP tools.

Client keys must match `config/mcp_clients.php` in the Formspring app (`cursor`, `claude-code`, `openclaw`, `hermes`, …).

## Checks before push

```bash
./scripts/check-no-secrets.sh
./scripts/check-docs.sh
./scripts/check-device-client.sh
./scripts/check-links.sh
./scripts/check-tool-names.sh
./scripts/check-product-coverage.sh
./scripts/check-setup-prompts-sync.sh   # requires sibling pixel-forms checkout
claude plugin validate . --strict
```

**MCP tool names:** the server exposes kebab-case names with a `-tool` suffix (`list-forms-tool`), never snake_case. `scripts/check-tool-names.sh` checks every backticked tool name in `commands/`, `agents/`, `skills/`, `rules/`, `prompts/` against `scripts/data/mcp-tools.txt`. When the server adds or renames tools, refresh the snapshot with a token (the token is only used for the request and never written):

```bash
FORMSPRING_TOKEN=... ./scripts/check-tool-names.sh --refresh
```

**Product coverage:** `scripts/check-product-coverage.sh` fails when a product slug in `scripts/data/products.txt` has no routing row (`| \`slug\` | … |`) in `skills/formspring/SKILL.md` or `rules/formspring-product-routing.mdc`, or no slash command in `scripts/data/product-commands.txt` (`<slug> <command>`, the command must exist under `commands/`). Workspace capabilities that are not `/products/*` pages (`contacts`, `agency`) are listed in `scripts/data/areas.txt` and need the same routing rows and command; they are left out of the `--live` diff. `--self-test` runs the negative tests (a missing product command, a missing area routing row). When formspring.io adds a product, run it with `--live` to diff the list against the site's `/products/*` links, then add the slug and its rows.

Never commit API tokens. Token placeholder syntax per client:

- Cursor (`mcp.json`): `${env:FORMSPRING_TOKEN}`
- Claude Code plugin (`.mcp.json`): `${user_config.formspring_token}`
- Claude Code manual config (docs only): `${FORMSPRING_TOKEN}` in JSON, or `$FORMSPRING_TOKEN` in a `claude mcp add` shell command

Never document `${env:...}` or `${user_config...}` for manual Claude Code setups; Claude Code would send them literally. `scripts/check-docs.sh` enforces this.

**Setup prompt sync:** Canonical text is `app/Mcp/SetupPrompts.php` in pixel-forms. After editing PHP, run:

```bash
cd ../pixel-forms && php artisan mcp:export-setup-prompts
```

That rewrites `prompts/*.md` here. Commit both repos when prompts change.
