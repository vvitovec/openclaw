#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/viktoor/.openclaw"
STATE_DIR="$ROOT/workspace/state/amlproof"
LOCK_DIR="$STATE_DIR/loop.lock"
PID_FILE="$STATE_DIR/loop.pid"
INTERVAL_SECONDS="${AMLPROOF_INTERVAL_SECONDS:-1200}"

mkdir -p "$STATE_DIR"

if ! mkdir "$LOCK_DIR" 2>/dev/null; then
  echo "AMLProof loop is already running." >&2
  exit 1
fi

cleanup() {
  rm -rf "$LOCK_DIR"
  rm -f "$PID_FILE"
}
trap cleanup EXIT

echo "$$" > "$PID_FILE"

while true; do
  "$ROOT/workspace/scripts/amlproof-once.sh"
  sleep "$INTERVAL_SECONDS"
done
