---
type: practice
framework: nocobase
level: intermediate
stage: 7
domain: office
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Model Tasks + Tags + Comments

## Goal
Extend `tasks` with M2M `tags` and polymorphic `comments`.

## Framework
NocoBase

## Level
Intermediate

## Concept
See `concepts/nocobase/intermediate/01-data-modeling.md`.

## Setup
- `tasks` from Stage 5.
- DB writable.

## Exercise
- **Goal:** Query `tasks?appends=tags,comments` returns full graph.
- **First-principles question:** Why does a through-table need its own primary key?
- **Action:**
  1. Create `tags` collection (`name unique`).
  2. M2M between `tasks` and `tags` (through `tasks_tags`).
  3. Create `comments` collection with polymorphic `attachable_type / attachable_id`.
  4. Create two tasks, tag them, add comments; query graph.
- **Expected result:** JSON contains task + tags + comments with proper nesting.
- **Validation check:** orphan count: `tasks_tags` rows referencing missing tasks = 0.
- **Common error:** missing through index → slow queries.
- **Fix:** add composite index on `(task_id, tag_id)`.
- **Telemetry event:** `audit_event.category=schema_change` per relation add.
- **Ontology note:** through-table is a first-class entity if it gets fields.
- **Agent/API angle:** agent queries graph with `?appends=` to avoid N+1.
- **Domain example:** office — tagging recurring tasks.
- **What this teaches:** schema clarity → query clarity.
- **Where this applies in production:** any tagging system.

## Tool workflow

### NocoBase
- Collections → Relations.

### Git/GitHub
- Commit schema export.

### Plane
- `kind/lesson` issue per relation type.

### VS Code
- REST Client `?appends=`.

### Obsidian
- Update ontology page.

### Grafana
- Orphan-count panel.

### Telemetry
- `audit_event`.

### Coding agent
- `appends`-aware queries.

## Troubleshooting
- Slow N+1 → add `appends`.

## References
- NocoBase Relations — https://docs.nocobase.com/handbook/data-source-main/relation — reference
