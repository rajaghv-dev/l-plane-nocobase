---
type: practice
framework: nocobase
level: advanced
stage: 12
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Register a Custom Workflow Trigger

## Goal
Trigger workflows on `agent_run_failed` event.

## Framework
NocoBase

## Level
Advanced

## Concept
See `concepts/nocobase/advanced/03-workflow-triggers.md`.

## Setup
- Plugin from practice 01.

## Exercise
- **Goal:** Workflow with trigger `Agent run failed` runs and emits `repair_event`.
- **First-principles question:** What guarantees the trigger fires *once* per failure?
- **Action:**
  1. Subclass `WorkflowTrigger`.
  2. Listen on `agent_run_failed` (DB hook or event bus).
  3. Register in plugin `load()`.
  4. Workflow uses it; emits `repair_event` and creates Plane `kind/repair` issue.
- **Expected result:** Failures create repairs reliably.
- **Validation check:** simulate 10 failures → 10 repairs (no duplicates).
- **Common error:** trigger firing on rollback transactions.
- **Fix:** fire on `afterCommit` only.
- **Telemetry event:** `repair_event`.
- **Ontology note:** trigger is the boundary into the workflow engine.
- **Agent/API angle:** agent author + test.
- **Domain example:** software-delivery — auto-repair.
- **What this teaches:** trigger idempotency.
- **Where this applies in production:** every event-driven control.

## Tool workflow

### NocoBase
- Plugin code.

### Git/GitHub
- Repo + tests.

### Plane
- Auto-created repair issues.

### VS Code
- Tests.

### Obsidian
- Trigger design.

### Grafana
- Trigger latency + count.

### Telemetry
- `repair_event`.

### Coding agent
- Author + reviewer.

## Troubleshooting
- Trigger duplicates → confirm `afterCommit` hook.

## References
- NocoBase Workflow Dev — https://docs.nocobase.com/development — reference
