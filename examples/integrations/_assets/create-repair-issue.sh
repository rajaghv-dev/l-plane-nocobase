#!/usr/bin/env bash
set -euo pipefail

# Create a Plane "kind/repair" issue from a failed validation summary.
# Usage: bash create-repair-issue.sh <stage> <summary>

: "${PLANE_BASE:?Set PLANE_BASE, e.g. https://api.plane.so}"
: "${PLANE_TOKEN:?Set PLANE_TOKEN}"
: "${PLANE_WORKSPACE:?Set PLANE_WORKSPACE slug}"
: "${PLANE_PROJECT:?Set PLANE_PROJECT id}"

STAGE="${1:?stage}"
SUMMARY="${2:?summary}"
CORRELATION_ID="${CORRELATION_ID:-$(uuidgen 2>/dev/null || date +%s%N)}"

curl -fsS -X POST \
  "$PLANE_BASE/api/v1/workspaces/$PLANE_WORKSPACE/projects/$PLANE_PROJECT/issues/" \
  -H "x-api-key: $PLANE_TOKEN" \
  -H "Content-Type: application/json" \
  -d "{
    \"name\": \"[REPAIR][stage-${STAGE}] Validation failed\",
    \"description_html\": \"<p>Auto-created by CI.</p><pre>${SUMMARY}</pre><p>correlation_id: ${CORRELATION_ID}</p>\",
    \"labels\": [\"kind/repair\", \"stage/${STAGE}\"]
  }"

echo "plane-repair-issue-created"
