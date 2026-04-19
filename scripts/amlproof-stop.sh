#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/viktoor/.openclaw"
STATE_DIR="$ROOT/workspace/state/amlproof"
PID_FILE="$STATE_DIR/loop.pid"

if [[ ! -f "$PID_FILE" ]]; then
  echo "AMLProof loop is not running."
  exit 0
fi

pid="$(cat "$PID_FILE")"
if kill -0 "$pid" 2>/dev/null; then
  kill "$pid"
  echo "Stopped AMLProof loop PID $pid"
else
  echo "PID $pid was not running"
fi

rm -f "$PID_FILE"
