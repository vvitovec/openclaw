#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/viktoor/.openclaw"
SUMMARY_JSON="$ROOT/workspace/state/natvian/latest-summary.json"
STATE_DIR="$ROOT/workspace/state/natvian"
PINTEREST_SUMMARY_JSON="$STATE_DIR/pinterest/latest-summary.json"
PINTEREST_QUEUE_JSON="$STATE_DIR/pinterest/queue.json"
HASH_FILE="$STATE_DIR/discord-last.sha"
LAST_SENT_FILE="$STATE_DIR/discord-last-sent-at.txt"
CONFIG_FILE="$ROOT/openclaw.json"
CHANNEL_ID="1494455096933613568"
MIN_INTERVAL_SECONDS="${NATVIAN_DISCORD_MIN_INTERVAL_SECONDS:-86400}"

force="${1:-}"
now_ts="$(date -u +%s)"

if [[ ! -f "$SUMMARY_JSON" ]]; then
  echo "Missing $SUMMARY_JSON" >&2
  exit 1
fi

bot_token="$(jq -r '.channels.discord.token' "$CONFIG_FILE")"
generated_at="$(jq -r '.generated_at' "$SUMMARY_JSON")"
completed="$(jq -r '.completed_orders_total' "$SUMMARY_JSON")"
failed="$(jq -r '.failed_orders_total' "$SUMMARY_JSON")"
sales_month="$(jq -r '.monthly_sales_total' "$SUMMARY_JSON")"
published="$(jq -r '.product_count_published' "$SUMMARY_JSON")"
reviews="$(jq -r '.review_count_total' "$SUMMARY_JSON")"
draft_count="$(jq 'length' "$STATE_DIR/draft-ids.json" 2>/dev/null || echo 0)"
top_products="$(jq -r '.top_products_recent[:3][] | "\(.name) (\(.qty)x)"' "$SUMMARY_JSON" | paste -sd ', ' -)"

pinterest_ready="n/a"
pinterest_blocked="n/a"
pinterest_config_blocked="n/a"
pinterest_rate_limited="n/a"
pinterest_queued="n/a"
pinterest_asset_jobs="n/a"
pinterest_ready_ids="n/a"
pinterest_live_ids="n/a"
tiktok_live_ids="n/a"
if [[ -f "$PINTEREST_SUMMARY_JSON" ]]; then
  pinterest_ready="$(jq -r '.status_counts.ready_to_queue // 0' "$PINTEREST_SUMMARY_JSON")"
  pinterest_blocked="$(jq -r '.status_counts.blocked_target_unpublished // 0' "$PINTEREST_SUMMARY_JSON")"
  pinterest_config_blocked="$(jq -r '.status_counts.blocked_channel_config // 0' "$PINTEREST_SUMMARY_JSON")"
  pinterest_rate_limited="$(jq -r '.status_counts.blocked_publish_rate_limit // 0' "$PINTEREST_SUMMARY_JSON")"
  pinterest_queued="$(jq -r '.status_counts.queued // 0' "$PINTEREST_SUMMARY_JSON")"
  pinterest_asset_jobs="$(jq -r '.asset_job_count // 0' "$PINTEREST_SUMMARY_JSON")"
fi
if [[ -f "$PINTEREST_QUEUE_JSON" ]]; then
  pinterest_ready_ids="$(jq -r '[.[] | select(.status == "ready_to_queue") | .id][0:3] | join(", ")' "$PINTEREST_QUEUE_JSON")"
  pinterest_live_ids="$(jq -r '[.[] | select(.publish.last_status == "sent" or .publish.published_at != null) | .id][0:4] | join(", ")' "$PINTEREST_QUEUE_JSON")"
  tiktok_live_ids="$(jq -r '[.[] | select(.tiktok.last_status == "sent" or .tiktok.published_at != null) | .id][0:4] | join(", ")' "$PINTEREST_QUEUE_JSON")"
  [[ -n "$pinterest_ready_ids" ]] || pinterest_ready_ids="n/a"
  [[ -n "$pinterest_live_ids" ]] || pinterest_live_ids="n/a"
  [[ -n "$tiktok_live_ids" ]] || tiktok_live_ids="n/a"
fi

message=$(
  cat <<EOF
Natvian ops update

- snapshot: $generated_at
- published products: $published
- completed orders: $completed
- failed orders: $failed
- sales this month: $sales_month CZK
- reviews: $reviews
- active content drafts: $draft_count
- top products from completed orders: ${top_products:-n/a}
- pinterest ready pins: $pinterest_ready
- pinterest blocked by unpublished target: $pinterest_blocked
- pinterest blocked by channel config: $pinterest_config_blocked
- pinterest blocked by publish rate limit: $pinterest_rate_limited
- pinterest queued pins: $pinterest_queued
- pinterest pending asset jobs: $pinterest_asset_jobs
- pinterest ready ids: $pinterest_ready_ids
- pinterest live ids: $pinterest_live_ids
- tiktok live ids: $tiktok_live_ids

Current focus:
1. reduce checkout/payment loss
2. push hero products instead of broad catalog
3. improve trust with better product content, review capture, and Pinterest-ready hero assets
EOF
)

new_hash="$(printf '%s' "$message" | sha256sum | awk '{print $1}')"
old_hash="$(cat "$HASH_FILE" 2>/dev/null || true)"
last_sent_ts="$(cat "$LAST_SENT_FILE" 2>/dev/null || true)"

if [[ "$force" != "--force" && -n "$last_sent_ts" ]]; then
  if [[ $((now_ts - last_sent_ts)) -lt $MIN_INTERVAL_SECONDS ]]; then
    echo "Discord daily throttle active; skipping update."
    exit 0
  fi
fi

if [[ "$force" != "--force" && -n "$old_hash" && "$old_hash" == "$new_hash" ]]; then
  echo "No meaningful change; skipping Discord update."
  exit 0
fi

payload="$(jq -Rn --arg content "$message" '{content: $content}')"

curl -fsS \
  -H "Authorization: Bot $bot_token" \
  -H "Content-Type: application/json" \
  -d "$payload" \
  "https://discord.com/api/v10/channels/$CHANNEL_ID/messages" >/dev/null

printf '%s' "$new_hash" > "$HASH_FILE"
printf '%s' "$now_ts" > "$LAST_SENT_FILE"
echo "Discord update sent."
