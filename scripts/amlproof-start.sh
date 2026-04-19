#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/viktoor/.openclaw"
STATE_DIR="$ROOT/workspace/state/amlproof"
PID_FILE="$STATE_DIR/loop.pid"
LOG_FILE="$STATE_DIR/loop.log"

mkdir -p "$STATE_DIR"

if [[ -f "$PID_FILE" ]]; then
  pid="$(cat "$PID_FILE")"
  if kill -0 "$pid" 2>/dev/null; then
    echo "AMLProof loop already running with PID $pid"
    exit 0
  fi
fi

nohup "$ROOT/workspace/scripts/amlproof-loop.sh" >> "$LOG_FILE" 2>&1 &
bootstrap_pid="$!"

for _ in 1 2 3 4 5; do
  if [[ -f "$PID_FILE" ]]; then
    pid="$(cat "$PID_FILE")"
    if kill -0 "$pid" 2>/dev/null; then
      echo "Started AMLProof loop with PID $pid"
      exit 0
    fi
  fi
  sleep 1
done

echo "$bootstrap_pid" > "$PID_FILE"
echo "Started AMLProof loop with bootstrap PID $bootstrap_pid"
