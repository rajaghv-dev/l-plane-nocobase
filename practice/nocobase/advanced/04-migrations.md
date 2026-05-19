---
type: practice
framework: nocobase
level: advanced
stage: 12
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
risky_actions: true
---

# Practice — Author a Two-Phase Migration

## Goal
Add `priority_score` (integer) to `tasks` and backfill from existing `priority` (enum) — schema, backfill, code-switch.

## Framework
NocoBase

## Level
Advanced

## Concept
See `concepts/nocobase/advanced/04-migrations.md`.

## Setup
- Existing `tasks` rows.
- CI Postgres for testing.

## Exercise
- **Goal:** Migration adds nullable column; backfill fills it; later migration sets NOT NULL.
- **First-principles question:** Why not do it in one migration?
- **Action:**
  1. Migration A: `ADD COLUMN priority_score INTEGER NULL;`.
  2. Backfill script: `UPDATE tasks SET priority_score = CASE priority WHEN 'urgent' THEN 5 ... END;`.
  3. Verify all rows non-null.
  4. Migration B: `ALTER COLUMN priority_score SET NOT NULL;`.
  5. Code switch reads new column.
- **Expected result:** zero-downtime migration possible.
- **Validation check:** integration test reuses prod-like data.
- **Common error:** flipping NOT NULL before backfill → migration fails.
- **Fix:** two phases mandatory.
- **Telemetry event:** `deployment_event.category=migration_completed`.
- **Ontology note:** `Migration` step is non-destructive then enforce-strict.
- **Agent/API angle:** agent proposes; humans approve.
- **Domain example:** software-delivery — schema evolution under traffic.
- **What this teaches:** decouple schema from data from code.
- **Where this applies in production:** every prod migration.

## Tool workflow

### NocoBase
- Migration files in plugin.

### Git/GitHub
- PR per migration.

### Plane
- Ops issue.

### VS Code
- Dry-run.

### Obsidian
- Change log.

### Grafana
- Migration duration panel.

### Telemetry
- `deployment_event`.

### Coding agent
- Proposes + dry-runs.

## Troubleshooting
- Backfill OOM → batch with `LIMIT`.

## References
- Postgres Migrations Patterns — https://www.postgresql.org/docs/current/ — reference
