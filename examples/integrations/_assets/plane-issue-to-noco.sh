#!/usr/bin/env bash
set -euo pipefail

# Plane → NocoBase relay (illustrative).
# Reads a webhook payload from stdin or file; POSTs to NocoBase plane_issues collection.

: "${NOCO_BASE:=http://localhost:13000}"
: "${NOCO_TOKEN:?Set NOCO_TOKEN}"

PAYLOAD="${1:-/dev/stdin}"

DATA=$(jq '{
  plane_issue_id: .issue.id,
  sequence_id: .issue.sequence_id,
  title: .issue.name,
  state: .issue.state,
  labels: (.issue.labels | join(",")),
  correlation_id: .correlation_id,
  created_at: .issue.created_at
}' "$PAYLOAD")

curl -fsS -X POST "$NOCO_BASE/api/plane_issues:create" \
  -H "Authorization: Bearer $NOCO_TOKEN" \
  -H "Content-Type: application/json" \
  -d "{\"values\": $DATA}"

# Emit audit event
curl -fsS -X POST "$NOCO_BASE/api/audit_events:create" \
  -H "Authorization: Bearer $NOCO_TOKEN" \
  -H "Content-Type: application/json" \
  -d "{\"values\": {\"event_type\": \"audit_event\", \"category\": \"plane_issue_synced\", \"correlation_id\": $(jq '.correlation_id' "$PAYLOAD")}}"

echo "synced"
