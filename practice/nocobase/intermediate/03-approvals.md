---
type: practice
framework: nocobase
level: intermediate
stage: 7
domain: compliance
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Approval Workflow for a Risky Change

## Goal
Workflow: when a task field `requires_approval=true` flips, pause and require role `lead` to approve.

## Framework
NocoBase

## Level
Intermediate

## Concept
See `concepts/nocobase/intermediate/03-approvals.md`.

## Setup
- Approval plugin enabled (if separate) or workflow approval node available.
- Role `lead` exists with at least one user.

## Exercise
- **Goal:** Task with `requires_approval=true` cannot exit "pending" until a `lead` approves.
- **First-principles question:** What is the safest default if the approver doesn't respond in 24 hours?
- **Action:**
  1. Add `requires_approval` boolean field to `tasks`.
  2. Workflow trigger: `tasks.requires_approval` becomes true.
  3. Approval node with role `lead`, decision required.
  4. Grant → set `tasks.status=approved`; Deny → `tasks.status=rejected`; Timeout (24h) → `tasks.status=escalated`.
- **Expected result:** lead's inbox shows the approval; decision moves the row.
- **Validation check:** audit row written per decision.
- **Common error:** approver and submitter are the same → block this with a condition.
- **Fix:** add condition `$context.data.createdBy != approver.id`.
- **Telemetry event:** `approval_requested`, `approval_granted/denied/timed_out`.
- **Ontology note:** `Approval` is a domain entity with `Decision`.
- **Agent/API angle:** agent may *request* but never *approve* its own work.
- **Domain example:** compliance — sensitive change gate.
- **What this teaches:** human-in-the-loop is auditable.
- **Where this applies in production:** every governed change.

## Tool workflow

### NocoBase
- Approval node.

### Plane
- Linked governance issue.

### Git/GitHub
- PR approval mirrored.

### VS Code
- API call snippets.

### Obsidian
- Approval map updated.

### Grafana
- `workflow-approvals` panel.

### Telemetry
- `approval_*`.

### Coding agent
- Submits only.

## Troubleshooting
- Pending forever → check approver inbox notifications + timeout.

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — overview
