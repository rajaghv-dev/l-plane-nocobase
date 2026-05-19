---
type: practice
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

# Practice — Create the Learning Project

## Goal
Inside your workspace, create the `LRN` project that will hold all stage work.

## Framework
Plane

## Level
Beginner

## Concept
See `concepts/plane/beginner/02-projects.md`.

## Setup
- Workspace from practice 01 exists.
- API token present.

## Exercise
- **Goal:** Project `LRN — Plane + NocoBase Learning` with identifier `LRN` exists.
- **First-principles question:** Why is the project identifier sticky once issues exist?
- **Action:** UI — create project. Set identifier to `LRN`. Add states: Backlog, Studying, Practising, Validating, Reflecting, Done, Repair.
- **Expected result:** Project visible; an issue's id appears as `LRN-1`.
- **Validation check:** Open project URL; verify state-set; `GET /projects/` returns the new id.
- **Common error:** auto-prefix collides with an existing repo prefix.
- **Fix:** pick a unique 3–5-letter prefix per project.
- **Telemetry event:** `audit_event` `{category: project_change, action: created}`.
- **Ontology note:** `Project` is owned by `Workspace`.
- **Agent/API angle:** agent will refer to this project by id, not name.
- **Domain example:** project-tracking domain — onboarding pipeline.
- **What this teaches:** delivery unit vs. identity unit.
- **Where this applies in production:** one product = one project, max.

## Tool workflow

### Git/GitHub
- Repo named matching the project prefix.
- Add a commit-msg hook that prefixes `LRN-` if missing.

### Plane
- Define the 7 states.
- Add labels: `lesson`, `practice`, `doubt`, `reflection`, `agent-task`, `repair`.

### NocoBase
- Audit row for project creation.

### VS Code
- Workspace folder = repo + Plane URL bookmark.

### Obsidian
- Create `obsidian/domains/agent-operations.md` cross-link to project.

### Grafana
- Add project label to learning dashboards.

### Telemetry
- Emit `audit_event` from creation script.

### Coding agent
- Note the project id; you'll pass it as an env var later.

## Troubleshooting
- Project identifier shows lowercase — it is case-displayed but stored as you set it.

## References
- Plane Projects — https://docs.plane.so/core-concepts/projects/projects-overview — overview
