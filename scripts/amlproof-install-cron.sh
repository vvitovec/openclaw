#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/viktoor/.openclaw"
SCHEDULE="${AMLPROOF_CRON_SCHEDULE:-*/20 * * * *}"
JOB="cd $ROOT && ./workspace/scripts/amlproof-once.sh >> ./workspace/state/amlproof/cron.log 2>&1"
START_MARKER="# BEGIN AMLPROOF WORKFLOW"
END_MARKER="# END AMLPROOF WORKFLOW"

existing="$(crontab -l 2>/dev/null || true)"
cleaned="$(printf '%s\n' "$existing" | sed "/^$START_MARKER$/,/^$END_MARKER$/d")"

{
  printf '%s\n' "$cleaned"
  printf '%s\n' "$START_MARKER"
  printf '%s %s\n' "$SCHEDULE" "$JOB"
  printf '%s\n' "$END_MARKER"
} | crontab -

echo "Installed AMLProof cron schedule: $SCHEDULE"
