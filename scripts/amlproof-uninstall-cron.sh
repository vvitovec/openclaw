#!/usr/bin/env bash
set -euo pipefail

START_MARKER="# BEGIN AMLPROOF WORKFLOW"
END_MARKER="# END AMLPROOF WORKFLOW"
existing="$(crontab -l 2>/dev/null || true)"
cleaned="$(printf '%s\n' "$existing" | sed "/^$START_MARKER$/,/^$END_MARKER$/d")"
printf '%s\n' "$cleaned" | crontab -
echo "Removed AMLProof cron schedule"
