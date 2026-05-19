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

# Plane Projects

Framework: Plane
Level: Beginner

## One-line intuition
A project is the second-level container that holds issues, cycles, modules, views, and members for a single delivery effort.

## Why this exists
Workspace is identity. Project is the *unit of work*. Issues, cycles, and views always live inside a project.

## First-principles explanation
- One project ≈ one product or sub-product
- Has its own members, states, labels, views, cycles, modules
- API: `workspaces/<slug>/projects/<project_id>/...`

## Micro-concepts
- project identifier (5-letter prefix) — appears on every issue, e.g. `WEB-12`
- project lead, members, default state-set, labels
- project visibility — public/private inside workspace

## UI view
Workspace sidebar → "+ Add Project". Each project has its own URL.

## API / automation view
- `POST /api/v1/workspaces/<slug>/projects/`
- `GET .../projects/<id>/`

## Workflow view
Project setup once per delivery. Then create cycles/modules/views inside.

## Telemetry view
- `audit_event` on creation / settings change
- `domain-coverage.schema.json` ties project to a domain tag

## Critical thinking
- Big project vs many small projects: where does productivity break?
- When does the 5-letter prefix start to hurt naming?
- What lives in project vs. in module?

## Systems thinking
Project ↔ Git repository: 1:1 is the cleanest mapping. Pre-commit hook adds project id prefix to commit messages.

## Agent/API perspective
Agent needs project id + workspace slug in its prompt. Never let an agent create projects without approval — projects are auditable scaffolding.

## Ontology perspective
- Entities: `Project`, `State`, `Label`, `Cycle`, `Module`, `View`
- Relationships: Project has Issues, Cycles, Modules, Views
- Invariants: each project has a non-empty state-set

## Practice session
See `practice/plane/beginner/02-projects.md`.

## Tool workflow
- Git/GitHub: 1:1 repo
- Plane: create project, define states
- NocoBase: `projects` audit
- VS Code: workspace folder per project
- Obsidian: project page in vault
- Grafana: project label
- Telemetry: `audit_event`
- Coding agent: project-scoped permissions

## References
- Plane Projects — https://docs.plane.so/core-concepts/projects/projects-overview — concept overview
