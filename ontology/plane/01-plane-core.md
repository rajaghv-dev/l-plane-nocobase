---
type: ontology
framework: plane
level: intermediate
stage: 10
domain: project-tracking
safe_domain: true
validated: true
---

# Ontology — Plane Core

## Entities

- `Workspace` — outermost organizational container; has `slug`, members, settings, billing
- `Project` — delivery effort inside a workspace; identifier (5-letter prefix), states, labels, members
- `Issue` — atomic unit of work; id, title, description, state, priority, assignees, labels, due date, parent
- `Cycle` — time-boxed batch of issues with start/end
- `Module` — thematic grouping (initiative/feature)
- `View` — saved query + layout
- `State` — workflow position (Backlog/Todo/InProgress/Done/Cancelled or custom)
- `Label` — categorical tag, ideally `axis/value`
- `Member` — user with role
- `Webhook` — outbound event emitter

## Relationships

- `Workspace` 1—N `Project`
- `Project` 1—N `Issue`, 1—N `Cycle`, 1—N `Module`, 1—N `View`
- `Issue` N—1 `Cycle` (optional), N—M `Module`, N—1 `Parent Issue` (optional)
- `Issue` 1—1 `State`, N—M `Label`, N—M `Assignee`
- `Webhook` belongs-to `Workspace`

## Events

- `issue_created`, `issue_updated`, `issue_state_changed`, `issue_closed`
- `cycle_started`, `cycle_completed`
- `module_status_changed`
- `webhook_delivery` (with retries)

## Invariants

- Every issue has exactly one current state
- An issue may be in 0 or 1 cycle at a time
- Workspace slug is unique and stable
- Project identifier (prefix) is immutable once issues exist

## Failure modes

- Webhook delivery failure → planning ↔ delivery desync
- Drift between label dictionary and use → views silently break
- Cycle scope creep → burndown lies
- Forced state change without evidence → audit hole

## Source-of-truth mapping

- Identity: Workspace + Member (Plane)
- Plan: Cycle, Module, Roadmap (Plane)
- Work record: Issue (Plane primary), audit mirror (NocoBase)
- Artifact: Git commit/PR
- Reflection: Obsidian

## Cross-links

- [[../../concepts/plane/beginner/01-workspaces]]
- [[../../concepts/plane/beginner/02-projects]]
- [[../../concepts/plane/beginner/03-issues]]
- [[../../telemetry/event-taxonomy]]
- [[../integration/00-integration-core]]
