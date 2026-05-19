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

# Plane Issues

Framework: Plane
Level: Beginner

## One-line intuition
An issue is the atomic unit of work — a story, a bug, a task, a learning step.

## Why this exists
Without a single unit you can't track progress, sequence, owner, or evidence.

## First-principles explanation
- Issue has: id, title, description, state, priority, assignees, labels, due date, parent
- Lives inside a project, can attach to a cycle and one or more modules
- Sub-issues form a 1-level tree

## Micro-concepts
- state — workflow position (Backlog → Todo → In Progress → Done → Cancelled)
- label — categorical tag
- priority — none/low/medium/high/urgent
- parent / sub-issue — hierarchy

## UI view
"My Issues", project board, list, calendar, gantt views.

## API / automation view
- `POST /workspaces/<slug>/projects/<id>/issues/`
- Webhook on state change → integrate with NocoBase and Git.

## Workflow view
- Open: state = Backlog
- Plan: assign cycle/module, owner, priority
- Work: state = In Progress
- Evidence: link Git commit / PR
- Close: state = Done; audit event

## Telemetry view
- `audit_event` on state change
- `validation_passed/failed` if linked to a script run

## Critical thinking
- When does a labels-and-states matrix start to lie about progress?
- Should every issue be a stage learning step? Why or why not?
- How do you decide one big issue vs. five small ones?

## Systems thinking
Issue id is the global join key for: Git branch name, NocoBase audit record, Obsidian reflection note.

## Agent/API perspective
A coding agent treats an issue as a "task envelope": pulls description, runs work, attaches commit SHA, closes via API.

## Ontology perspective
- Entities: `Issue`, `State`, `Label`, `Assignee`, `Priority`, `ParentIssue`
- Events: `issue_created`, `issue_state_changed`, `issue_closed`
- Invariants: every issue has exactly one state at a time

## Practice session
See `practice/plane/beginner/03-issues.md`.

## Tool workflow
- Git/GitHub: branch `<project_prefix>-<id>-<slug>`
- Plane: create / move issues
- NocoBase: mirror in `plane_issues` audit collection
- VS Code: open issue id from command palette
- Obsidian: reflection note per issue id
- Grafana: panel on state transitions
- Telemetry: `audit_event`, `validation_*`
- Coding agent: scoped read/write on issues only

## References
- Plane Issues — https://docs.plane.so/core-concepts/issues/issues-overview — concept overview
