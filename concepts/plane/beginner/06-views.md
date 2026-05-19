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

# Plane Views

Framework: Plane
Level: Beginner

## One-line intuition
A view is a saved query + layout over your issues.

## Why this exists
You ask the same questions every day ("what's stuck", "what's mine", "what's overdue"). Views make those questions one click.

## First-principles explanation
- View = filters + grouping + sorting + layout (list/board/calendar/gantt/spreadsheet)
- Lives at workspace level (cross-project) or project level
- Read-only over issues; no new state

## Micro-concepts
- filter, group-by, sort, layout
- workspace view vs. project view
- private vs. shared

## UI view
Workspace → Views; or Project → Views.

## API / automation view
- Endpoints: `GET .../views/`, filter object stored as JSON

## Workflow view
- Define views once
- Use them as dashboards for stand-ups and stage reviews

## Telemetry view
- `ui_decision` event when a learner pins a new view as their default

## Critical thinking
- When does a view become a substitute for missing data hygiene?
- How many views before they become noise?
- What is the difference between a view and a Grafana dashboard?

## Systems thinking
A view is to Plane what a Dataview block is to Obsidian — both express *intent* over raw records.

## Agent/API perspective
Agents do not need views (they query the API directly). Views are for humans.

## Ontology perspective
- Entities: `View`
- Relationships: View defines a Filter over Issues
- Invariants: a view's filter is a pure function of issue attributes

## Practice session
See `practice/plane/beginner/06-views.md`.

## Tool workflow
- Plane: create views ("Stuck", "Mine", "Stage 4")
- VS Code: bookmark URLs
- Obsidian: link views from daily-learning note
- Grafana: complementary, not replacement
- Telemetry: `ui_decision`
- Coding agent: queries API directly

## References
- Plane Views — https://docs.plane.so/core-concepts/views/views-overview — concept overview
