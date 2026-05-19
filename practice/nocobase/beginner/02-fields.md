---
type: practice
framework: nocobase
level: beginner
stage: 5
domain: office
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Tighten Field Constraints

## Goal
Make `tasks.title` required + unique-per-owner, set defaults, and observe validation failures.

## Framework
NocoBase

## Level
Beginner

## Concept
See `concepts/nocobase/beginner/02-fields.md`.

## Setup
- `tasks` collection from practice 01.

## Exercise
- **Goal:** Constraints rejected at API and form.
- **First-principles question:** Why is a field-level constraint cheaper than a workflow guard?
- **Action:**
  1. Make `title` `required: true`.
  2. Add composite unique index `(owner, title)`.
  3. Set `status` default = `todo`.
  4. Attempt to POST a duplicate `(owner, title)` via API → expect failure.
- **Expected result:** 400 with a unique-violation message.
- **Validation check:** error body names the conflicting fields.
- **Common error:** legacy duplicate rows block index creation.
- **Fix:** dedupe before adding the constraint.
- **Telemetry event:** `validation_failed` `{check: unique_violation}`.
- **Ontology note:** invariant — `(owner, title)` unique.
- **Agent/API angle:** agent's `tasks:create` must handle 400 and retry with a unique title.
- **Domain example:** office — no two open tasks with the same title for the same owner.
- **What this teaches:** the cheapest validation lives in the schema.
- **Where this applies in production:** anti-duplicate guard rails.

## Tool workflow

### Git/GitHub
- Commit updated schema export.

### Plane
- Sub-issue for the constraint change.

### NocoBase
- Admin → Collections → edit fields/index.

### VS Code
- Diff old vs new JSON.

### Obsidian
- Update `obsidian/ontology/nocobase/tasks.md` invariants list.

### Grafana
- Panel on `validation_failed` for `tasks`.

### Telemetry
- Emit `validation_failed` for any 400 from `tasks:create`.

### Coding agent
- Agent retry-with-backoff policy reads response code, not error text.

## Troubleshooting
- "Cannot create index" → preexisting duplicates; clean rows first.

## References
- NocoBase Fields — https://docs.nocobase.com/handbook/data-source-main/field — reference
