---
type: lesson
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

# NocoBase Data Modeling

Framework: NocoBase
Level: Intermediate

## One-line intuition
Model relations explicitly; resist stuffing JSON; name foreign keys after the relationship.

## Why this exists
Schema is the source of truth for UI, API, validation, and reports. If it's wrong, everything bends.

## First-principles explanation
- One-to-many: `Task` belongs-to `User` (owner)
- Many-to-many: `Task` ↔ `Tag`
- Polymorphic: `Comment` belongs-to either `Task` or `Doubt`
- Tree: `Department` parent/child

## Micro-concepts
- `belongsTo`, `hasOne`, `hasMany`, `belongsToMany`
- through table for M2M
- soft delete and revision history

## UI view
Collection → "+ Field → Relation" then choose type.

## API / automation view
- Query `appends=` to embed relations.
- `?filter[]` works on relation fields with dotted paths.

## Workflow view
Workflows often traverse relations: "for each task of this user, do X".

## Telemetry view
- `audit_event.category=schema_change` on every relation add.
- Track query depth via spans to spot N+1 patterns.

## Critical thinking
- When does polymorphism beat two-relations-and-a-discriminator?
- What's the cost of soft-delete on relations?
- When does a M2M become a domain entity in its own right?

## Systems thinking
NocoBase schema is your *vocabulary*; agent prompts and API consumers all key off it.

## Agent/API perspective
Agents must use `appends` to fetch related fields they're allowed to see; pre-compute filters to avoid leaking.

## Ontology perspective
- Entities: `Collection`, `Field`, `Relation`, `ThroughTable`
- Invariants: every relation has a clear owner; cascading delete documented.

## Practice session
See `practice/nocobase/intermediate/01-data-modeling.md`.

## Tool workflow
- NocoBase: define relations
- Git/GitHub: schema export commit
- Plane: model change ticket
- VS Code: review JSON
- Obsidian: ontology map updated
- Grafana: relation health (orphans count)
- Telemetry: `audit_event`
- Coding agent: relation-aware queries

## References
- NocoBase Relations — https://docs.nocobase.com/handbook/data-source-main/relation — concept
