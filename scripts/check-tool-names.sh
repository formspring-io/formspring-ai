#!/usr/bin/env bash
# Guards agent-facing docs against MCP tool names the live server does not expose.
#
# The Formspring MCP server names every tool in kebab-case with a "-tool" suffix
# (`list-forms-tool`). Older docs used snake_case (`list_forms`), which agents then
# failed to call. This check fails when, in commands/ agents/ skills/ rules/ prompts/:
#   - a backticked snake_case token (`verb_noun`) equals a snapshot tool once
#     "_" -> "-" and "-tool" are applied (i.e. the old wrong spelling), or
#   - a backticked `*-tool` name is not in the snapshot (typo or removed tool).
#
# Snapshot: scripts/data/mcp-tools.txt (one tool name per line, sorted, no secrets).
# Refresh it with a token (never commit the token):
#   FORMSPRING_TOKEN=... ./scripts/check-tool-names.sh --refresh
set -euo pipefail

cd "$(dirname "$0")/.."

SNAPSHOT=scripts/data/mcp-tools.txt
SERVER="${FORMSPRING_MCP_URL:-https://formspring.io/mcp-server}"

if [ "${1:-}" = "--refresh" ]; then
  : "${FORMSPRING_TOKEN:?set FORMSPRING_TOKEN to refresh the snapshot}"
  command -v jq >/dev/null || { echo "jq is required for --refresh" >&2; exit 1; }
  tmp=$(mktemp)
  trap 'rm -f "$tmp"' EXIT
  cursor=""
  : > "$tmp"
  while :; do
    if [ -n "$cursor" ]; then
      params=$(jq -nc --arg c "$cursor" '{cursor:$c}')
    else
      params='{}'
    fi
    body=$(jq -nc --argjson p "$params" '{jsonrpc:"2.0",id:1,method:"tools/list",params:$p}')
    resp=$(curl -fsS "$SERVER" \
      -H "Authorization: Bearer ${FORMSPRING_TOKEN}" \
      -H 'Content-Type: application/json' \
      -H 'Accept: application/json, text/event-stream' \
      --data "$body" | sed -n 's/^data: //p;/^{/p')
    echo "$resp" | jq -r '.result.tools[].name' >> "$tmp"
    cursor=$(echo "$resp" | jq -r '.result.nextCursor // empty')
    [ -n "$cursor" ] || break
  done
  [ -s "$tmp" ] || { echo "tools/list returned no tools" >&2; exit 1; }
  sort -u "$tmp" > "$SNAPSHOT"
  echo "Wrote $(wc -l < "$SNAPSHOT" | tr -d ' ') tool names to $SNAPSHOT"
  exit 0
fi

[ -s "$SNAPSHOT" ] || { echo "missing snapshot $SNAPSHOT" >&2; exit 1; }

files=$(git ls-files 'commands/*' 'agents/*' 'skills/*' 'skills/**' 'rules/*' 'prompts/*' | sort -u)
fail=0

# snake_case spelling of every snapshot tool: list-forms-tool -> list_forms
snake=$(sed -e 's/-tool$//' -e 's/-/_/g' "$SNAPSHOT")

while IFS=: read -r file line token; do
  [ -n "$token" ] || continue
  name=${token//\`/}
  if printf '%s\n' "$snake" | grep -qxF "$name"; then
    kebab="$(printf '%s' "$name" | tr '_' '-')-tool"
    echo "$file:$line: \`$name\` is not an MCP tool; use \`$kebab\`" >&2
    fail=1
  fi
done < <(grep -noE '`[a-z][a-z0-9]*(_[a-z0-9]+)+`' $files || true)

while IFS=: read -r file line token; do
  [ -n "$token" ] || continue
  name=${token//\`/}
  if ! grep -qxF "$name" "$SNAPSHOT"; then
    echo "$file:$line: \`$name\` is not in $SNAPSHOT (typo, or refresh the snapshot)" >&2
    fail=1
  fi
done < <(grep -noE '`[a-z0-9]+(-[a-z0-9]+)*-tool`' $files || true)

if [ "$fail" -ne 0 ]; then
  echo "error: MCP tool names in docs do not match the live server" >&2
  exit 1
fi

echo "MCP tool names OK ($(wc -l < "$SNAPSHOT" | tr -d ' ') tools in snapshot)."
