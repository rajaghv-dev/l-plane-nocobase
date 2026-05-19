---
type: practice
framework: plane
level: advanced
stage: 11
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Webhook + Bulk API Automation

## Goal
Configure a signed webhook to NocoBase and a Bash script that bulk-imports issues from a CSV.

## Framework
Plane

## Level
Advanced

## Concept
See `concepts/plane/advanced/02-api-automation.md`.

## Setup
- Self-hosted or cloud Plane.
- NocoBase webhook endpoint.
- Sample CSV `examples/integrations/_assets/issues.csv` (10 rows).

## Exercise
- **Goal:** Webhook signed via HMAC + bulk-import script idempotent.
- **First-principles question:** Why is HMAC better than a shared secret query param?
- **Action:**
  1. Plane settings → webhooks → URL = NocoBase endpoint; secret stored.
  2. NocoBase HTTP receiver validates HMAC; rejects invalid.
  3. Bash script reads CSV; for each row POSTs to `/issues/`; sets `external_id` for idempotency.
  4. Re-run script; verify zero duplicates.
- **Expected result:** 10 issues created; 0 duplicates on re-run.
- **Validation check:** count of `plane_issues` rows in NocoBase = 10.
- **Common error:** HMAC mismatch due to trailing newline.
- **Fix:** strip whitespace before signing.
- **Telemetry event:** `api_call_*`, `audit_event.category=webhook_delivery`.
- **Ontology note:** `Webhook`, `Delivery`, `Signature`.
- **Agent/API angle:** agent uses idempotent operations.
- **Domain example:** software-delivery — bulk migration.
- **What this teaches:** sign + idempotent.
- **Where this applies in production:** every integration.

## Tool workflow

### Plane
- Webhooks + tokens.

### NocoBase
- Receiver + audit.

### Git/GitHub
- Scripts committed.

### VS Code
- REST Client.

### Obsidian
- API cheat sheet.

### Grafana
- Webhook lag + API latency.

### Telemetry
- Full event set.

### Coding agent
- Uses script + tokens.

## Troubleshooting
- 401 → wrong header; Plane uses `x-api-key`.

## References
- Plane API — https://developers.plane.so/ — reference
