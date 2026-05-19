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

# NocoBase Views and Forms

Framework: NocoBase
Level: Beginner

## One-line intuition
Views render lists; forms write records. Both are UI bound to a collection.

## Why this exists
Most users never touch the API. The UI is the workflow surface.

## First-principles explanation
- Views: table, kanban, calendar, gantt, gallery — all read collections
- Forms: create or update — bound to a collection
- Drag-and-drop block layout

## Micro-concepts
- block, action, filter, sort, pagination
- inline edit, drawer edit, popup form
- form validations from field constraints

## UI view
Pages → drop a "Table" or "Form" block → bind to a collection → arrange.

## API / automation view
Views and forms are pure UI; they call the same REST endpoints as the API.

## Workflow view
Form submission can trigger a workflow.

## Telemetry view
- `ui_decision` on form submit
- `validation_failed` when constraints reject input

## Critical thinking
- When does kanban beat table for the same data?
- When is the gantt view dishonest? (Estimates without history.)
- What does pagination hide?

## Systems thinking
Form is to NocoBase what Plane's "create issue" dialog is to Plane — same affordance, different domain.

## Agent/API perspective
Agents bypass forms and write via API. Forms validations should mirror API validations; otherwise agents and humans behave differently.

## Ontology perspective
- Entity: `Block`, `Action`
- Relationship: `Block` reads/writes `Collection`
- Invariants: read blocks never mutate; action blocks do.

## Practice session
See `practice/nocobase/beginner/03-views-and-forms.md`.

## Tool workflow
- NocoBase: page with table + form
- Plane: issue for each new page
- Git/GitHub: page config export commit
- VS Code: open JSON page export
- Obsidian: page map note
- Grafana: panel on form submissions
- Telemetry: `ui_decision`
- Coding agent: API-only path

## References
- NocoBase Blocks — https://docs.nocobase.com/handbook/ui/blocks/block-overview — overview
