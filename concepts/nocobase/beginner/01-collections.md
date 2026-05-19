---
type: lesson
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

# NocoBase Collections

Framework: NocoBase
Level: Beginner

## One-line intuition
A collection is a table with a UI and an API — your business state lives here.

## Why this exists
You need persistent, structured, schema-defined state with audit. Free-form documents drift; collections don't.

## First-principles explanation
- Collection = name + fields + relations + indexes
- Maps to a database table; UI/API are generated
- Records are CRUD-able with role permissions

## Micro-concepts
- field, type, relation, index, primary key
- general / tree / file / SQL collection
- system fields: `id`, `createdAt`, `updatedAt`, `createdBy`

## UI view
Admin → Collections → New collection.

## API / automation view
- REST: `/api/<collection>/`
- Each field has type-specific validation

## Workflow view
Collections are the *substrate* workflows act on; they trigger and write back into collections.

## Telemetry view
- `audit_event` `{category: schema_change}` on collection alteration
- Per-record changes captured in NocoBase's built-in revision log if enabled

## Critical thinking
- When is a collection wrong? (e.g., high-velocity events).
- What does "general" vs "tree" really change?
- When do you need a relation vs. an enum field?

## Systems thinking
Plane = planning, Git = artifact, NocoBase = state. Each issue/PR can map to a row in a NocoBase collection.

## Agent/API perspective
Agent must call `/api/<collection>:list` or `:create` with a role-scoped token. Errors at this boundary are usually role permission misses.

## Ontology perspective
- Entity: `Collection`, `Field`, `Record`
- Relationship: `Record` belongs-to `Collection`
- Invariant: every record has `id`, `createdAt`

## Practice session
See `practice/nocobase/beginner/01-collections.md`.

## Tool workflow
- NocoBase: create collection
- Git/GitHub: commit migration export to repo
- Plane: planning issue for schema change
- VS Code: edit migration JSON
- Obsidian: ontology page per collection
- Grafana: row count panel via Postgres datasource
- Telemetry: `audit_event`
- Coding agent: scoped API token

## References
- NocoBase docs — https://docs.nocobase.com/ — overview
- NocoBase Collections — https://docs.nocobase.com/handbook/collections — concept
