#!/usr/bin/env bash
# Guards user-facing install docs against known-broken instructions:
#  - Claude Code manual setup (`~/.claude.json`, `claude mcp ...`) paired with Cursor's
#    `${env:VAR}` or the plugin-only `${user_config.*}` syntax. Claude Code only expands
#    `${VAR}` / `${VAR:-default}`, so those placeholders would be sent literally.
#  - References to the private app repo (`resources/docs/mcp`).
# A "paragraph" is a run of text plus any fenced code blocks that follow it.
set -euo pipefail

cd "$(dirname "$0")/.."

files=$(git ls-files README.md 'commands/*.md' 'skills/*.md' 'skills/**/*.md')
fail=0

if grep -nF 'resources/docs/mcp' $files; then
  echo "error: user-facing docs reference the private app repo (resources/docs/mcp)" >&2
  fail=1
fi

for f in $files; do
  if ! awk -v file="$f" '
    function flush() {
      if (block ~ /(~\/\.claude\.json|claude mcp)/ && block ~ /\$\{(env:|user_config)/) {
        printf "%s:%d: Claude Code manual config uses ${env:...} or ${user_config...}; use ${FORMSPRING_TOKEN} (JSON) or $FORMSPRING_TOKEN (shell)\n", file, start > "/dev/stderr"
        bad = 1
      }
      block = ""; start = NR
    }
    BEGIN { start = 1 }
    /^[[:space:]]*```/ { infence = !infence; block = block "\n" $0; prev_blank = 0; next }
    infence { block = block "\n" $0; next }
    /^[[:space:]]*$/ { prev_blank = 1; next }
    { if (prev_blank || /^#/) flush(); prev_blank = 0; block = block "\n" $0 }
    END { flush(); exit bad }
  ' "$f"; then
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  exit 1
fi
echo "ok: install docs use the right token syntax per client"
