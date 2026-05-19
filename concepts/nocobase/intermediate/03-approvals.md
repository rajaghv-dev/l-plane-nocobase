---
type: lesson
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

# NocoBase Approvals

Framework: NocoBase
Level: Intermediate

## One-line intuition
An approval is a workflow that pauses until an actor with the right role decides yes/no.

## Why this exists
Some operations require *human judgment* before commit. Approvals capture that.

## First-principles explanation
- Approval node = role + condition + decision (grant/deny/timeout)
- Pauses workflow until decision
- On grant: continues; on deny: branches; on timeout: branches or fails

## Micro-concepts
- approver, role, multi-step approval, escalation
- comment on decision (mandatory)
- record-level approval vs. workflow-level

## UI view
Approver receives a task in their inbox; clicks Approve/Deny + comment.

## API / automation view
- Approval status reachable via `/approvals` plugin endpoints.
- Agent can *request* approval; agent must *not* grant its own.

## Workflow view
Triggers downstream nodes only on grant.

## Telemetry view
- `approval_requested`, `approval_granted`, `approval_denied`, `approval_timed_out`
- latency histogram

## Critical thinking
- When does approval add value vs. friction?
- What's the safest default on timeout?
- How do you avoid rubber-stamping?

## Systems thinking
Approvals are the *governance* face of NocoBase, mirroring Plane's stage gates.

## Agent/API perspective
An agent can submit work; humans approve. Never let the agent be both submitter and approver.

## Ontology perspective
- Entities: `Approval`, `Decision`, `Approver`
- Invariants: every decision has an approver and a timestamp.

## Practice session
See `practice/nocobase/intermediate/03-approvals.md`.

## Tool workflow
- NocoBase: approval node
- Plane: governance issue
- Git/GitHub: PR-level approval mirrored
- Obsidian: approval map
- Grafana: `workflow-approvals`
- Telemetry: `approval_*`
- Coding agent: request only

## References
- NocoBase Workflow Approval — https://docs.nocobase.com/handbook/workflow — overview
