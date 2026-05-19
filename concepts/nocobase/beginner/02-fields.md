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

# NocoBase Fields

Framework: NocoBase
Level: Beginner

## One-line intuition
A field is the type-safe attribute of a collection — name + type + constraints.

## Why this exists
Validation, indexing, and UI rendering all derive from the field type. Free text breaks them all.

## First-principles explanation
- Each field has a *database type* and a *UI type*
- Constraints: required, unique, default, max length, regex
- Relational fields produce links between collections

## Micro-concepts
- text, integer, decimal, boolean, date, datetime, JSON
- single-select, multi-select, rich-text, attachment
- relation kinds: one-to-one, one-to-many, many-to-many

## UI view
Collection → "+ Field" → pick type → set constraints.

## API / automation view
- Each field maps to a property in the record JSON.
- Relations expose `xxx_id` and nested objects via `appends` query.

## Workflow view
Fields are the inputs/outputs of workflow nodes. A workflow reads field A, writes field B.

## Telemetry view
- `audit_event` on field add/remove (schema change)
- Required + unique violations surface as `validation_failed`

## Critical thinking
- When does a single-select beat a related collection?
- When do you over-normalize?
- What's the cost of changing a field type after rows exist?

## Systems thinking
The field set is your business vocabulary; treat it like a schema-governed dictionary.

## Agent/API perspective
Agent reading must respect *visible* fields per role. Use `appends` for relations.

## Ontology perspective
- Entity: `Field`
- Relationship: `Field` belongs-to `Collection`; `Relation` connects two collections
- Invariants: required ⇒ value cannot be null

## Practice session
See `practice/nocobase/beginner/02-fields.md`.

## Tool workflow
- NocoBase: add fields
- Git/GitHub: export schema JSON, commit
- Plane: change ticket if fields are user-visible
- VS Code: review JSON diff
- Obsidian: ontology page lists fields
- Grafana: type-distribution panel
- Telemetry: `audit_event`, `validation_failed`
- Coding agent: respects role visibility

## References
- NocoBase Fields — https://docs.nocobase.com/handbook/data-source-main/field — reference
