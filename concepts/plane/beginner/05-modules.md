---
type: lesson
framework: plane
level: beginner
stage: 4
domain: project-tracking
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Plane Modules

Framework: Plane
Level: Beginner

## One-line intuition
A module is a *thematic* grouping of issues — a feature, an initiative, a workstream.

## Why this exists
Cycles are time-boxed; modules are theme-boxed. You need both axes.

## First-principles explanation
- Module = name + optional dates + members + issues
- Issues can belong to multiple modules (unlike cycles)
- Modules persist across cycles

## Micro-concepts
- module lead, status (planned/active/paused/completed/cancelled)
- module ↔ cycle: orthogonal axes

## UI view
Project → Modules → list/board/gantt.

## API / automation view
- `POST /projects/<id>/modules/`
- `POST /modules/<id>/module-issues/`

## Workflow view
- Define module = scoped initiative
- Issues created across cycles slot into the module
- Module closes when its outcome is reached, regardless of cycle

## Telemetry view
- `audit_event` on module status change
- coverage map: which modules touched per cycle (panel idea)

## Critical thinking
- When does an "initiative" deserve a module vs. a label?
- If issues belong to many modules, how do you avoid noise?
- What makes a "module" different from a "cycle"?

## Systems thinking
Module mirrors a NocoBase "feature" record. Both cross-reference Plane issue ids.

## Agent/API perspective
Agents use module membership to scope a *theme* (e.g., "all telemetry work"), independent of the cycle.

## Ontology perspective
- Entities: `Module`, `ModuleIssue`
- Events: `module_created`, `module_status_changed`
- Invariants: an issue may be in zero, one, or many modules

## Practice session
See `practice/plane/beginner/05-modules.md`.

## Tool workflow
- Plane: create module, attach issues
- Git/GitHub: optional label per module
- NocoBase: `features` collection mirrors modules
- Obsidian: module map
- Grafana: coverage panel
- Telemetry: audit events
- Coding agent: theme-aware tasking

## References
- Plane Modules — https://docs.plane.so/core-concepts/modules/modules-overview — concept overview
