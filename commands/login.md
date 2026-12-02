---
description: Sign in to Formspring via browser (device authorization) and print FORMSPRING_TOKEN export
disable-model-invocation: true
---

# Formspring login (device authorization)

Run the device authorization script:

```bash
PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT:-${CURSOR_PLUGIN_ROOT:-}}"
"${PLUGIN_ROOT}/scripts/device-auth.sh"
```

The script detects the client it runs in (`claude-code` in Claude Code, `cursor` in Cursor). To sign in for a different client, set `FORMSPRING_DEVICE_CLIENT` or pass the key as an argument. If the client cannot be detected, the script stops and lists the valid keys.

**Client keys:** `cursor`, `claude-code`, `claude-desktop`, `vscode`, `openclaw`, `hermes`, `chatgpt`, `codex` (must match [MCP client config](https://formspring.io/mcp)).

After you approve in the browser:

1. Save the token:
   - **Claude Code plugin:** paste the token value into the plugin's `formspring_token` setting. The plugin reads only that setting; exporting `FORMSPRING_TOKEN` does not configure it.
   - **Cursor or a manual (non-plugin) MCP config:** add the printed `export FORMSPRING_TOKEN=...` to your shell profile.
2. Reload the IDE and confirm `formspring` is connected (`/mcp` in Claude Code, **Settings → MCP** in Cursor).
3. Run **`/formspring:verify-setup`** (or paste the verify prompt from [formspring.io/mcp/setup](https://formspring.io/mcp/setup)).

Docs: [Device authorization](https://formspring.io/docs/mcp/device-authorization)
