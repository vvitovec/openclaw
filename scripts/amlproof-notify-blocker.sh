#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/viktoor/.openclaw"
BLOCKERS_FILE="$ROOT/workspace/amlproof/BLOCKERS.md"
STATE_DIR="$ROOT/workspace/state/amlproof"
CHANNEL_ID="${AMLPROOF_DISCORD_CHANNEL_ID:-1494466644200919123}"
USER_ID="${AMLPROOF_DISCORD_USER_ID:-1445519205318529075}"
MESSAGE="${1:-}"
STAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

mkdir -p "$STATE_DIR"

if [[ -z "$MESSAGE" ]]; then
  echo "Usage: $0 \"short blocker summary\"" >&2
  exit 1
fi

if [[ ! -f "$BLOCKERS_FILE" ]]; then
  printf '# AMLProof Blockers\n\n' > "$BLOCKERS_FILE"
fi

printf '\n- %s: %s\n' "$STAMP" "$MESSAGE" >> "$BLOCKERS_FILE"

if [[ -z "$CHANNEL_ID" ]]; then
  echo "No AML Discord channel configured. Logged locally only." | tee -a "$STATE_DIR/blocker-notify.log"
  exit 0
fi

"$ROOT/bin/openclaw" message send \
  --channel discord \
  --target "channel:${CHANNEL_ID}" \
  -m "<@${USER_ID}> AML workflow blocker: ${MESSAGE}" \
  >> "$STATE_DIR/blocker-notify.log" 2>&1
