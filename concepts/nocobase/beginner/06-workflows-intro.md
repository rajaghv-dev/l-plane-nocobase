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

# NocoBase Workflows (Intro)

Framework: NocoBase
Level: Beginner

## One-line intuition
A workflow is "trigger → conditions → actions" wired in the UI.

## Why this exists
Most business rules are conditional reactions to data events. Without workflows you scatter that logic in code, hooks, and minds.

## First-principles explanation
- Trigger types: record created/updated/deleted, schedule, manual, API
- Steps: condition, query, calculation, code, http request, notification, create/update/delete record, approval
- Output: log of execution + record changes

## Micro-concepts
- trigger, condition, action, branch, loop
- variables: `$context`, `$record`, previous-step outputs
- failure handling: retry, skip, fail-fast

## UI view
Settings → Workflow → New workflow → drag-and-drop nodes.

## API / automation view
Workflows can call any HTTP endpoint and consume webhooks; they are themselves runnable via API.

## Workflow view
A workflow is the *operator* of small automation. Stage 7 will go deeper.

## Telemetry view
- `workflow_step_executed` per node
- `workflow_run_completed` / `_failed`
- `audit_event` on configuration change

## Critical thinking
- When is a workflow better than a SQL trigger? When worse?
- Where do silent workflow failures hide?
- What's the failure radius if the same workflow is also called manually?

## Systems thinking
Workflow is your *control plane* expressing "what happens on event X". Plane plans it; NocoBase runs it; Grafana watches it.

## Agent/API perspective
Agents can be a *trigger* (via webhook) or an *action* (call agent API). Always emit `agent_run_*` so the workflow's audit trail joins the agent's trail.

## Ontology perspective
- Entity: `Workflow`, `Step`, `Run`
- Relationship: `Run` belongs-to `Workflow`; `Run` contains `StepExecution`s
- Invariants: every run has a final status

## Practice session
See `practice/nocobase/beginner/06-workflows-intro.md`.

## Tool workflow
- NocoBase: define one record-created workflow
- Plane: ticket the change
- Git/GitHub: export workflow JSON
- Obsidian: workflow map note
- Grafana: workflow-execution dashboard
- Telemetry: `workflow_step_executed`
- Coding agent: hook the agent as a step

## References
- NocoBase Workflows — https://docs.nocobase.com/handbook/workflow — concept overview
