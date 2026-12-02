#!/usr/bin/env bash
# RFC 8628 device authorization for Formspring MCP plugins.
# Usage: ./scripts/device-auth.sh [--print-client] [client_key]
#   Client key resolution (first match wins):
#     1. the client_key argument
#     2. FORMSPRING_DEVICE_CLIENT
#     3. auto-detection: CLAUDE_PLUGIN_ROOT -> claude-code, CURSOR_PLUGIN_ROOT -> cursor,
#        CLAUDECODE=1 -> claude-code, CURSOR_TRACE_ID or TERM_PROGRAM=cursor -> cursor
#     4. interactive prompt (TTY only); otherwise exit with the list of valid keys
#   --print-client  print the resolved client key and exit (no network).
set -euo pipefail

API_BASE="${FORMSPRING_API_URL:-https://formspring.io}"
# Must match config/mcp_clients.php in the Formspring app.
VALID_CLIENTS=(cursor claude-code claude-desktop vscode openclaw hermes chatgpt codex)

PRINT_CLIENT=0
CLIENT_ARG=""
for arg in "$@"; do
  case "$arg" in
    --print-client) PRINT_CLIENT=1 ;;
    -h | --help)
      sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    -*)
      echo "Unknown option: ${arg}" >&2
      exit 2
      ;;
    *)
      if [[ -n "$CLIENT_ARG" ]]; then
        echo "Only one client_key may be given." >&2
        exit 2
      fi
      CLIENT_ARG="$arg"
      ;;
  esac
done

valid_keys_message() {
  local list
  list=$(printf ', %s' "${VALID_CLIENTS[@]}")
  echo "Valid client keys: ${list:2}"
}

is_valid_client() {
  local key
  for key in "${VALID_CLIENTS[@]}"; do
    [[ "$key" == "$1" ]] && return 0
  done
  return 1
}

detect_client() {
  if [[ -n "${CLAUDE_PLUGIN_ROOT:-}" ]]; then
    echo claude-code
  elif [[ -n "${CURSOR_PLUGIN_ROOT:-}" ]]; then
    echo cursor
  elif [[ "${CLAUDECODE:-}" == "1" ]]; then
    echo claude-code
  elif [[ -n "${CURSOR_TRACE_ID:-}" ]] || [[ "$(printf '%s' "${TERM_PROGRAM:-}" | tr '[:upper:]' '[:lower:]')" == "cursor" ]]; then
    echo cursor
  fi
}

CLIENT="${CLIENT_ARG:-${FORMSPRING_DEVICE_CLIENT:-}}"
if [[ -z "$CLIENT" ]]; then
  CLIENT="$(detect_client)"
fi

if [[ -z "$CLIENT" && "$PRINT_CLIENT" -eq 0 && -t 0 && -t 2 ]]; then
  echo "Could not detect which AI client you are signing in from." >&2
  valid_keys_message >&2
  read -r -p "Client key: " CLIENT
fi

if [[ -z "$CLIENT" ]]; then
  echo "Could not detect the AI client. Pass a client key or set FORMSPRING_DEVICE_CLIENT." >&2
  echo "Usage: $0 <client_key>" >&2
  valid_keys_message >&2
  exit 1
fi

if ! is_valid_client "$CLIENT"; then
  echo "Unknown client key: ${CLIENT}" >&2
  valid_keys_message >&2
  exit 1
fi

if [[ "$PRINT_CLIENT" -eq 1 ]]; then
  echo "$CLIENT"
  exit 0
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "This script requires jq (brew install jq)." >&2
  exit 1
fi

echo "Starting Formspring device authorization for client: ${CLIENT}" >&2

SESSION=$(curl -fsS -X POST "${API_BASE}/mcp/device/session" \
  -H 'Accept: application/json' \
  -H 'Content-Type: application/json' \
  -d "{\"client\":\"${CLIENT}\"}")

DEVICE_CODE=$(echo "$SESSION" | jq -r '.device_code')
USER_CODE=$(echo "$SESSION" | jq -r '.user_code')
VERIFY_URI=$(echo "$SESSION" | jq -r '.verification_uri_complete // .verification_uri')
INTERVAL=$(echo "$SESSION" | jq -r '.interval // 5')

echo "" >&2
echo "  1. Open: ${VERIFY_URI}" >&2
echo "  2. Sign in and approve (code: ${USER_CODE})" >&2
echo "" >&2

if command -v open >/dev/null 2>&1; then
  open "${VERIFY_URI}" >/dev/null 2>&1 || true
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open "${VERIFY_URI}" >/dev/null 2>&1 || true
fi

ATTEMPTS=120
for ((i = 0; i < ATTEMPTS; i++)); do
  sleep "${INTERVAL}"
  RESULT=$(curl -fsS -X POST "${API_BASE}/mcp/device/token" \
    -H 'Accept: application/json' \
    -H 'Content-Type: application/json' \
    -d "{\"device_code\":\"${DEVICE_CODE}\"}" || echo '{"status":"error"}')

  STATUS=$(echo "$RESULT" | jq -r '.status')

  if [[ "$STATUS" == "success" ]]; then
    TOKEN=$(echo "$RESULT" | jq -r '.access_token')
    echo "export FORMSPRING_TOKEN='${TOKEN}'"
    echo "" >&2
    echo "Next steps:" >&2
    echo "  1. Add the export above to your shell profile or Claude Code formspring_token." >&2
    echo "  2. Reload your IDE; enable MCP server formspring." >&2
    echo "  3. Run /formspring:verify-setup (Claude Code) or paste the verify prompt from:" >&2
    echo "     ${API_BASE}/mcp/setup" >&2
    exit 0
  fi

  if [[ "$STATUS" == "access_denied" || "$STATUS" == "expired_token" ]]; then
    echo "Authorization failed: ${STATUS}" >&2
    exit 1
  fi

  if [[ "$STATUS" == "error" ]]; then
    echo "Token poll request failed." >&2
    exit 1
  fi

  INTERVAL=$(echo "$RESULT" | jq -r '.interval // '"${INTERVAL}")
  echo "Waiting for approval… (${USER_CODE})" >&2
done

echo "Timed out waiting for approval." >&2
exit 1
