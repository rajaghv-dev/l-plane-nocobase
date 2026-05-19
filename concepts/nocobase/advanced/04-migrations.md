---
type: lesson
framework: nocobase
level: advanced
stage: 12
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Migrations

Framework: NocoBase
Level: Advanced

## One-line intuition
Migrations are versioned, idempotent, ordered DB changes shipped with your plugin.

## Why this exists
Plugins evolve. The schema must move forward (and sometimes backward).

## First-principles explanation
- File-per-migration, timestamp-prefixed
- `up()` / `down()`
- Recorded in `migrations` table
- Run automatically on `upgrade`

## Micro-concepts
- destructive vs. non-destructive
- data backfill vs. schema change
- ordering: schema, then backfill, then code switch

## UI view
None (logs only).

## API / automation view
- `yarn nocobase upgrade`

## Workflow view
Operational: plan migration → backup → migrate → verify → roll forward.

## Telemetry view
- `deployment_event.category=migration_*`
- p95 migration duration

## Critical thinking
- When is a destructive migration unavoidable? How do you stage it?
- What's your rollback story when `down()` is impractical?
- How do you test migrations against production-shaped data?

## Systems thinking
Migrations are the *time axis* of your schema.

## Agent/API perspective
Agent proposes; humans approve; CI runs.

## Ontology perspective
- Entities: `Migration`, `Version`
- Invariants: each migration runs once per environment

## Practice session
See `practice/nocobase/advanced/04-migrations.md`.

## Tool workflow
- NocoBase: migration files
- Git/GitHub: PR per migration
- Plane: ops issue
- VS Code: dry-run
- Obsidian: change log
- Grafana: migration panel
- Telemetry: `deployment_event`
- Coding agent: proposes + dry-runs

## References
- Sequelize Migrations — https://sequelize.org/docs/v6/other-topics/migrations/ — reference
