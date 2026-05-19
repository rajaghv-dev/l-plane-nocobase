---
type: lesson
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

# Plane Backup and Restore

Framework: Plane
Level: Advanced

## One-line intuition
Backups are stories about restore. The story must be tested.

## Why this exists
A backup you cannot restore is theater.

## First-principles explanation
- Postgres dump (logical) — `pg_dump`
- MinIO/S3 snapshot
- Config + secrets (out-of-band)
- Restore drill on a separate environment

## Micro-concepts
- RPO, RTO
- point-in-time recovery (WAL)
- restore order (DB → storage → app)

## UI view
None for backup — operational only.

## API / automation view
Schedules in CI / cron; logs to NocoBase `deployment_events`.

## Workflow view
- Daily logical dump
- Weekly physical snapshot
- Quarterly full restore drill (separate env)

## Telemetry view
- `deployment_event.category=backup_completed/failed`
- duration histogram
- size gauge

## Critical thinking
- When did you last verify your backups?
- Where is the secret store backed up?
- What's the cost of 0 RPO vs. 1 hour vs. 24 hours?

## Systems thinking
Treat backup + restore as a *property* of the system, not an extra script.

## Agent/API perspective
Agents can monitor + alert; never auto-restore.

## Ontology perspective
- Entities: `Backup`, `Restore`, `Drill`
- Invariants: every backup has a verified restore within a known window

## Practice session
See `practice/plane/advanced/04-backup-and-restore.md`.

## Tool workflow
- Plane: ops issues for drills
- NocoBase: `deployment_events`
- Git/GitHub: backup scripts
- VS Code: cron preview
- Obsidian: runbook
- Grafana: backup dashboard
- Telemetry: `deployment_event`
- Coding agent: alert-only

## References
- PostgreSQL Backup — https://www.postgresql.org/docs/current/backup.html — official
