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
risky_actions: true
---

# Practice — Backup and Restore Drill

## Goal
Take a backup of self-hosted Plane; restore into a parallel environment; verify data.

## Framework
Plane

## Level
Advanced

## Concept
See `concepts/plane/advanced/04-backup-and-restore.md`.

## Setup
- Self-hosted Plane from practice 01.
- A second compose stack on different ports.

## Exercise
- **Goal:** End-to-end backup → restore → verify.
- **First-principles question:** what is your RPO/RTO target for this drill?
- **Action:**
  1. `pg_dump` Plane DB to file.
  2. MinIO snapshot.
  3. Spin up the second stack.
  4. Restore DB + objects.
  5. Login and verify a known issue is present.
  6. Tear down second stack.
- **Expected result:** restored stack identical at time T.
- **Validation check:** restored issue count matches source ±0.
- **Common error:** restoring out of order (storage before DB).
- **Fix:** DB first, then storage, then app.
- **Telemetry event:** `deployment_event.backup_completed/restore_completed`.
- **Ontology note:** `Backup`, `Restore`, `Drill`.
- **Agent/API angle:** agent watches; never restores autonomously.
- **Domain example:** software-delivery — incident readiness.
- **What this teaches:** the backup story is the restore story.
- **Where this applies in production:** every production system.

## Tool workflow

### Plane
- N/A (subject).

### NocoBase
- `deployments` audit.

### Git/GitHub
- Backup scripts in repo.

### VS Code
- Cron preview.

### Obsidian
- Runbook.

### Grafana
- Backup dashboard.

### Telemetry
- `deployment_event`.

### Coding agent
- Alert + monitor only.

## Troubleshooting
- Restore mismatch → check WAL retention.

## References
- PostgreSQL pg_dump — https://www.postgresql.org/docs/current/app-pgdump.html — reference
