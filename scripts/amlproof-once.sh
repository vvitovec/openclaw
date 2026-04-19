#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/viktoor/.openclaw"
STATE_DIR="$ROOT/workspace/state/amlproof"
SUMMARY_FILE="$STATE_DIR/latest-summary.json"
PROMPT_FILE="$ROOT/workspace/amlproof/RUN_PROMPT.md"
SESSION_ID="${AMLPROOF_SESSION_ID:-amlproof-workflow}"
TIMEOUT_SECONDS="${AMLPROOF_AGENT_TIMEOUT_SECONDS:-900}"
REFRESH_SECONDS="${AMLPROOF_REFRESH_SECONDS:-3600}"
LOG_FILE="$STATE_DIR/loop.log"

mkdir -p "$STATE_DIR"

needs_refresh="true"
if [[ -f "$SUMMARY_FILE" ]]; then
  now_epoch="$(date +%s)"
  file_epoch="$(stat -c %Y "$SUMMARY_FILE")"
  age="$((now_epoch - file_epoch))"
  if (( age < REFRESH_SECONDS )); then
    needs_refresh="false"
  fi
fi

if [[ "$needs_refresh" == "true" ]]; then
  "$ROOT/workspace/scripts/amlproof-research.sh" >> "$LOG_FILE" 2>&1 || true
fi

PROMPT="$(cat "$PROMPT_FILE")"
STAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

{
  echo
  echo "[$STAMP] amlproof-once start"
  "$ROOT/bin/openclaw" agent --local --session-id "$SESSION_ID" --timeout "$TIMEOUT_SECONDS" -m "$PROMPT"
  echo "[$STAMP] amlproof-once done"
} >> "$LOG_FILE" 2>&1
