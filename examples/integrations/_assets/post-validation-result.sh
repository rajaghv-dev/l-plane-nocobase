#!/usr/bin/env bash
set -euo pipefail

# Post a validation result to NocoBase.
# Usage: bash post-validation-result.sh passed|failed [failures_json]

: "${NOCO_BASE:=http://localhost:13000}"
: "${NOCO_TOKEN:?Set NOCO_TOKEN}"

STATUS="${1:?passed|failed}"
FAILURES_JSON="${2:-[]}"
STAGE="${STAGE:-0}"
CORRELATION_ID="${CORRELATION_ID:-$(uuidgen 2>/dev/null || date +%s%N)}"
SCRIPT="${SCRIPT:-validate-stage.sh}"

curl -fsS -X POST "$NOCO_BASE/api/validation_runs:create" \
  -H "Authorization: Bearer $NOCO_TOKEN" \
  -H "Content-Type: application/json" \
  -d "{
    \"values\": {
      \"event_type\": \"validation_${STATUS}\",
      \"category\": \"validation\",
      \"correlation_id\": \"$CORRELATION_ID\",
      \"stage\": $STAGE,
      \"status\": \"$STATUS\",
      \"script\": \"$SCRIPT\",
      \"failures\": $FAILURES_JSON,
      \"timestamp\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\"
    }
  }"

echo "validation-posted: $STATUS"
