---
type: practice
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

# Practice — First Record-Trigger Workflow

## Goal
Workflow: when a `task` is created with `status=todo`, send a notification and stamp `audit_events`.

## Framework
NocoBase

## Level
Beginner

## Concept
See `concepts/nocobase/beginner/06-workflows-intro.md`.

## Setup
- `tasks` collection.
- `audit_events` collection with fields `category`, `correlation_id`, `payload (JSON)`.

## Exercise
- **Goal:** Creating a `task` row leads to one audit record.
- **First-principles question:** Where would you place this rule if not in a workflow?
- **Action:**
  1. Workflow → New → trigger `record created on tasks`.
  2. Condition: `status == todo`.
  3. Action 1: create record on `audit_events` `{category: "task_created", correlation_id: $context.data.id, payload: $context.data}`.
  4. Action 2 (optional): notification.
- **Expected result:** New task → new audit row visible.
- **Validation check:** audit row count = task count after the trigger window.
- **Common error:** condition mis-typed → workflow runs for every status.
- **Fix:** add stricter condition.
- **Telemetry event:** `workflow_step_executed` per step; `workflow_run_completed` at the end.
- **Ontology note:** `Workflow` consumes `Record` and writes `AuditEvent`.
- **Agent/API angle:** an agent can be a downstream action (HTTP step) — use scoped token.
- **Domain example:** office — every new task creates an audit trail.
- **What this teaches:** event-driven business logic without code.
- **Where this applies in production:** every regulated change.

## Tool workflow

### NocoBase
- Workflow tab.

### Git/GitHub
- Export workflow JSON, commit.

### Plane
- Issue tagged `workflow-change`.

### VS Code
- Review JSON diff.

### Obsidian
- `obsidian/mcp-agent/audit-map.md` cross-link.

### Grafana
- `workflow-execution` panel.

### Telemetry
- `workflow_step_executed`.

### Coding agent
- HTTP step calls agent service if needed.

## Troubleshooting
- Workflow never runs → trigger collection misnamed, or workflow is disabled.

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — concept
