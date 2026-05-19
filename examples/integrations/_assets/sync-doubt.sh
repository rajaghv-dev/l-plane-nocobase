#!/usr/bin/env bash
set -euo pipefail

# Sync an Obsidian doubt note to Plane (issue) and NocoBase (doubts row).

: "${NOCO_BASE:?Set NOCO_BASE}"
: "${NOCO_TOKEN:?Set NOCO_TOKEN}"
: "${PLANE_BASE:?Set PLANE_BASE}"
: "${PLANE_TOKEN:?Set PLANE_TOKEN}"
: "${PLANE_WORKSPACE:?Set PLANE_WORKSPACE}"
: "${PLANE_PROJECT:?Set PLANE_PROJECT}"

NOTE="${1:?path to doubt note}"
[ -f "$NOTE" ] || { echo "not found: $NOTE"; exit 1; }

TITLE=$(grep -m1 '^# ' "$NOTE" | sed 's/^# //')
CORRELATION_ID=$(uuidgen 2>/dev/null || date +%s%N)
TODAY=$(date -u +%Y-%m-%dT%H:%M:%SZ)

# 1. Plane issue
curl -fsS -X POST \
  "$PLANE_BASE/api/v1/workspaces/$PLANE_WORKSPACE/projects/$PLANE_PROJECT/issues/" \
  -H "x-api-key: $PLANE_TOKEN" -H "Content-Type: application/json" \
  -d "{\"name\": \"[DOUBT] $TITLE\", \"description_html\": \"<p>obsidian: $NOTE</p><p>correlation_id: $CORRELATION_ID</p>\", \"labels\": [\"kind/doubt\"]}"

# 2. NocoBase doubts row
curl -fsS -X POST "$NOCO_BASE/api/doubts:create" \
  -H "Authorization: Bearer $NOCO_TOKEN" -H "Content-Type: application/json" \
  -d "{\"values\": {\"title\": \"$TITLE\", \"status\": \"open\", \"correlation_id\": \"$CORRELATION_ID\", \"linked_obsidian_note\": \"$NOTE\", \"opened_at\": \"$TODAY\"}}"

echo "doubt-synced correlation_id=$CORRELATION_ID"
