#!/usr/bin/env bash
set -euo pipefail

# Emit a fake agent run as structured JSON logs to stdout.
# Ship via Promtail/Alloy to Loki, or grep locally.

: "${CORRELATION_ID:=$(uuidgen 2>/dev/null || date +%s%N)}"
: "${AGENT:=claude-sonnet-4-6}"
: "${STAGE:=8}"
: "${FRAMEWORK:=integration}"

NOW() { date -u +%Y-%m-%dT%H:%M:%S.%3NZ; }
EMIT() {
  local kind="$1"; shift
  jq -nc \
    --arg ts "$(NOW)" \
    --arg cid "$CORRELATION_ID" \
    --arg agent "$AGENT" \
    --argjson stage "$STAGE" \
    --arg fw "$FRAMEWORK" \
    --arg kind "$kind" \
    --argjson attrs "${1:-{}}" \
    '{
       timestamp: $ts, level: "info",
       event_id: ("evt-" + ($ts | tostring)),
       event_type: $kind, category: "agent_run",
       correlation_id: $cid, actor: ("agent:" + $agent),
       framework: $fw, stage: $stage,
       attributes: $attrs
     }'
}

EMIT agent_run_started '{"tokens_in":0}'
sleep 1
EMIT agent_run_completed '{"duration_ms":1000,"tokens_in":1200,"tokens_out":540,"result":"success"}'
