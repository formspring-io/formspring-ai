#!/usr/bin/env bash
# Guards product discovery: every Formspring product in scripts/data/products.txt
# must have a routing row in the skill and in the Cursor rule, so an agent can
# route any product to the right MCP tools, and at least one slash command under
# commands/ (mapped in scripts/data/product-commands.txt as "<slug> <command>").
#
# A routing row is a markdown table row whose first cell is the backticked
# product slug, for example: | `bookings` | Booking page ... | `create-booking-page-tool` |
#
#   ./scripts/check-product-coverage.sh          # offline check (CI)
#   ./scripts/check-product-coverage.sh --live   # also diff products.txt against
#                                                # the /products/* links on formspring.io
#   ./scripts/check-product-coverage.sh --self-test  # negative test: drop one product's
#                                                # commands from the map, expect failure
set -euo pipefail

cd "$(dirname "$0")/.."

PRODUCTS=scripts/data/products.txt
FILES=(skills/formspring/SKILL.md rules/formspring-product-routing.mdc)
COMMANDS="${PRODUCT_COMMANDS:-scripts/data/product-commands.txt}"

if [ "${1:-}" = "--self-test" ]; then
  tmp=$(mktemp)
  trap 'rm -f "$tmp"' EXIT
  first=$(head -n1 "$PRODUCTS")
  awk -v s="$first" '$1 != s' "$COMMANDS" > "$tmp"
  if PRODUCT_COMMANDS="$tmp" "$0" >/dev/null 2>&1; then
    echo "self-test failed: removing the commands for \`$first\` did not fail the check" >&2
    exit 1
  fi
  echo "Self-test OK (missing command for \`$first\` is caught)."
  exec "$0"
fi

[ -s "$PRODUCTS" ] || { echo "missing $PRODUCTS" >&2; exit 1; }
[ -s "$COMMANDS" ] || { echo "missing $COMMANDS" >&2; exit 1; }

fail=0
count=0
while IFS= read -r slug; do
  [ -n "$slug" ] || continue
  count=$((count + 1))
  for f in "${FILES[@]}"; do
    if ! grep -qE "^\| \`${slug}\` \|.*-tool\`" "$f"; then
      echo "$f: no routing row for product \`$slug\` (expected a table row starting with | \`$slug\` | that names its tools)" >&2
      fail=1
    fi
  done
  cmds=$(awk -v s="$slug" '$1 == s { print $2 }' "$COMMANDS")
  if [ -z "$cmds" ]; then
    echo "$COMMANDS: no slash command for product \`$slug\` (add a line: $slug <command>)" >&2
    fail=1
  fi
  for c in $cmds; do
    if [ ! -s "commands/$c.md" ]; then
      echo "$COMMANDS: product \`$slug\` maps to missing commands/$c.md" >&2
      fail=1
    fi
  done
done < "$PRODUCTS"

if [ "${1:-}" = "--live" ]; then
  url="${FORMSPRING_URL:-https://formspring.io}/"
  live=$(curl -fsSL "$url" | grep -oE 'href="(https://formspring\.io)?/products/[a-z0-9-]+"' \
    | sed -E 's#.*/products/([a-z0-9-]+)"#\1#' | sort -u)
  [ -n "$live" ] || { echo "no /products/* links found on $url" >&2; exit 1; }
  if ! diff_out=$(diff <(sort -u "$PRODUCTS") <(printf '%s\n' "$live")); then
    echo "$PRODUCTS differs from the /products/* links on $url (< only in products.txt, > only on the site):" >&2
    echo "$diff_out" >&2
    fail=1
  fi
fi

if [ "$fail" -ne 0 ]; then
  echo "error: product routing or commands do not cover every Formspring product" >&2
  exit 1
fi

echo "Product routing OK ($count products in ${FILES[*]}; each has a command in $COMMANDS)."
