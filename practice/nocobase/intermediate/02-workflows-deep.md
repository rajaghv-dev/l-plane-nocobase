---
type: practice
framework: nocobase
level: intermediate
stage: 7
domain: office
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Build a Branching Workflow

## Goal
Workflow: on task created → if `priority=urgent`, send notification; else stamp audit row.

## Framework
NocoBase

## Level
Intermediate

## Concept
See `concepts/nocobase/intermediate/02-workflows-deep.md`.

## Setup
- `tasks` with `priority` field (single-select).

## Exercise
- **Goal:** Two distinct paths visible in workflow run logs.
- **First-principles question:** Why must each branch end in an explicit action?
- **Action:**
  1. Workflow → trigger `tasks created`.
  2. Condition node: `$context.data.priority == urgent`.
  3. True branch → notification node.
  4. False branch → create audit row.
  5. Create one urgent + one normal task; observe both branches.
- **Expected result:** distinct run logs per branch.
- **Validation check:** `workflow_step_executed` count = 2 per run (cond + action).
- **Common error:** missing else branch → workflow runs but does nothing.
- **Fix:** always provide an else branch.
- **Telemetry event:** `workflow_step_executed`, `workflow_run_completed`.
- **Ontology note:** branches are explicit edges in the DAG.
- **Agent/API angle:** an HTTP step can call the agent for "decide".
- **Domain example:** office — urgent task escalation.
- **What this teaches:** explicit branching beats implicit defaults.
- **Where this applies in production:** every conditional automation.

## Tool workflow

### NocoBase
- Workflow editor.

### Git/GitHub
- Export workflow.

### Plane
- Workflow change issue.

### VS Code
- Review JSON.

### Obsidian
- Workflow map.

### Grafana
- `workflow-execution` panel.

### Telemetry
- Full event set.

### Coding agent
- HTTP-callable node.

## Troubleshooting
- Branch silent → check condition expression syntax.

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — overview
