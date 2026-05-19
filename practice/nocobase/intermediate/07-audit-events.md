---
type: practice
framework: nocobase
level: intermediate
stage: 7
domain: compliance
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Append-Only Audit

## Goal
Stand up `audit_events` and have every workflow emit at least one row.

## Framework
NocoBase

## Level
Intermediate

## Concept
See `concepts/nocobase/intermediate/07-audit-events.md`.

## Setup
- Schema: `reports/schemas/workflow-events.schema.json`.

## Exercise
- **Goal:** Every workflow run produces one audit row per significant step.
- **First-principles question:** What proves the audit is *append-only*?
- **Action:**
  1. Create `audit_events` collection.
  2. Disable update + delete actions for everyone except `admin`.
  3. Update each workflow to emit `audit_events:create` per significant step.
  4. Add a Postgres trigger preventing UPDATE/DELETE outside `admin`.
- **Expected result:** count(audit_events) only grows over time.
- **Validation check:** test delete by `member` → 403.
- **Common error:** `admin` accidentally deletes for cleanup.
- **Fix:** export, then delete in a separate maintenance window with a ticket.
- **Telemetry event:** `audit_event`.
- **Ontology note:** append-only invariant.
- **Agent/API angle:** agent emits audit rows; never deletes.
- **Domain example:** compliance — change log.
- **What this teaches:** memory must be cheap to add, hard to remove.
- **Where this applies in production:** every regulated system.

## Tool workflow

### NocoBase
- ACL + collection.

### Plane
- Audit-governance issue.

### Git/GitHub
- Audit export job.

### VS Code
- Query snippets.

### Obsidian
- Audit map.

### Grafana
- `workflow-audit` panel.

### Telemetry
- `audit_event`.

### Coding agent
- Emits only.

## Troubleshooting
- Trigger blocks legitimate cleanup → use a maintenance role + ticket.

## References
- PostgreSQL Triggers — https://www.postgresql.org/docs/current/sql-createtrigger.html — reference
