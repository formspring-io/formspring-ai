#!/usr/bin/env bash
# Verifies client-key resolution in device-auth.sh (--print-client mode, no network).
set -euo pipefail

cd "$(dirname "$0")/.."

SCRIPT=./scripts/device-auth.sh
fail=0

# Run with a clean environment so the caller's own CLAUDECODE / TERM_PROGRAM don't leak in.
run() { env -i PATH="$PATH" HOME="${HOME:-/tmp}" "$@" bash "$SCRIPT" --print-client "${EXTRA_ARGS[@]+"${EXTRA_ARGS[@]}"}" </dev/null 2>&1; }

expect() {
  local name="$1" want="$2"; shift 2
  local out rc=0
  out=$(run "$@") || rc=$?
  if [[ $rc -ne 0 || "$out" != "$want" ]]; then
    echo "FAIL ${name}: expected '${want}' (exit 0), got '${out}' (exit ${rc})" >&2
    fail=1
  else
    echo "ok   ${name}"
  fi
}

expect_fail() {
  local name="$1" needle="$2"; shift 2
  local out rc=0
  out=$(run "$@") || rc=$?
  if [[ $rc -eq 0 || "$out" != *"$needle"* || "$out" != *"claude-code"* || "$out" != *"codex"* ]]; then
    echo "FAIL ${name}: expected non-zero exit with key list, got '${out}' (exit ${rc})" >&2
    fail=1
  else
    echo "ok   ${name}"
  fi
}

EXTRA_ARGS=()
expect "claude plugin root"        claude-code CLAUDE_PLUGIN_ROOT=/x
expect "CLAUDECODE=1"              claude-code CLAUDECODE=1
expect "cursor plugin root"        cursor      CURSOR_PLUGIN_ROOT=/x
expect "CURSOR_TRACE_ID"           cursor      CURSOR_TRACE_ID=abc
expect "TERM_PROGRAM=cursor"       cursor      TERM_PROGRAM=cursor
expect "claude wins over cursor terminal" claude-code CLAUDECODE=1 TERM_PROGRAM=cursor
expect "env override"              vscode      FORMSPRING_DEVICE_CLIENT=vscode CLAUDE_PLUGIN_ROOT=/x
expect_fail "nothing detectable"   "Could not detect"
expect_fail "unknown env key"      "Unknown client key: nope" FORMSPRING_DEVICE_CLIENT=nope

EXTRA_ARGS=(openclaw)
expect "argument wins over env"    openclaw    FORMSPRING_DEVICE_CLIENT=vscode CLAUDE_PLUGIN_ROOT=/x
EXTRA_ARGS=(bogus)
expect_fail "unknown argument key" "Unknown client key: bogus" CLAUDE_PLUGIN_ROOT=/x

if [[ $fail -ne 0 ]]; then
  echo "device client resolution checks failed" >&2
  exit 1
fi
echo "device client resolution checks passed"
