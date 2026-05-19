#!/usr/bin/env bash
set -euo pipefail

# Record a deploy event in NocoBase.
# Usage:
#   bash record-deploy.sh --pr <id> --sha <git_sha> --env <env> [--correlation-id <id>]

: "${NOCO_BASE:?Set NOCO_BASE}"
: "${NOCO_TOKEN:?Set NOCO_TOKEN}"

PR=""
SHA=""
ENVIRONMENT=""
CORRELATION_ID="${CORRELATION_ID:-$(uuidgen 2>/dev/null || date +%s%N)}"

while [ $# -gt 0 ]; do
  case "$1" in
    --pr)              PR="$2"; shift 2 ;;
    --sha)             SHA="$2"; shift 2 ;;
    --env)             ENVIRONMENT="$2"; shift 2 ;;
    --correlation-id)  CORRELATION_ID="$2"; shift 2 ;;
    *) echo "unknown arg: $1"; exit 2 ;;
  esac
done

[ -n "$PR" ] && [ -n "$SHA" ] && [ -n "$ENVIRONMENT" ] || {
  echo "Usage: bash record-deploy.sh --pr <id> --sha <git_sha> --env <env>"
  exit 2
}

curl -fsS -X POST "$NOCO_BASE/api/deployments:create" \
  -H "Authorization: Bearer $NOCO_TOKEN" \
  -H "Content-Type: application/json" \
  -d "{
    \"values\": {
      \"pr_number\": \"$PR\",
      \"git_commit_sha\": \"$SHA\",
      \"environment\": \"$ENVIRONMENT\",
      \"correlation_id\": \"$CORRELATION_ID\",
      \"status\": \"completed\",
      \"timestamp\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\"
    }
  }"

curl -fsS -X POST "$NOCO_BASE/api/audit_events:create" \
  -H "Authorization: Bearer $NOCO_TOKEN" \
  -H "Content-Type: application/json" \
  -d "{
    \"values\": {
      \"event_type\": \"audit_event\",
      \"category\": \"deploy_completed\",
      \"correlation_id\": \"$CORRELATION_ID\",
      \"attributes\": { \"pr\": \"$PR\", \"sha\": \"$SHA\", \"env\": \"$ENVIRONMENT\" }
    }
  }"

echo "deploy-recorded correlation_id=$CORRELATION_ID env=$ENVIRONMENT sha=$SHA"
