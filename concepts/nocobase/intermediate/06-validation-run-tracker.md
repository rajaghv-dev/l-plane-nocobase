---
type: lesson
framework: nocobase
level: intermediate
stage: 7
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Validation-Run Tracker Collection

Framework: NocoBase
Level: Intermediate

## One-line intuition
Every validation execution (script, CI job, manual check) is one row in `validation_runs`.

## Why this exists
Validation outcomes drive stage gates and repair tickets. Without a record you cannot prove completion.

## First-principles explanation
- Fields: `script`, `stage`, `status`, `failures (JSON)`, `duration_seconds`, `correlation_id`
- Linked to `agent_runs` when the agent ran it
- Linked to Plane issue when the issue was the trigger

## Micro-concepts
- pass / fail / repaired
- `failures` array of `{check, message, file, severity}`
- repair link: `repair_of_event_id`

## UI view
Page `Validation Runs` with filters by `stage` and `status`.

## API / automation view
- `validation_runs:create` from scripts/CI on completion
- Conform to `reports/schemas/validation-report.schema.json`

## Workflow view
On `validation_failed`, workflow creates a `repair` Plane issue tagged `stage/<N>`.

## Telemetry view
- `validation_passed` / `validation_failed` / `repair_event`
- pass-rate gauge

## Critical thinking
- When is a failure *expected* (gating step) vs. *unexpected* (regression)?
- What is the SLA for repair after a fail?
- How do you avoid alert fatigue from flaky validations?

## Systems thinking
Validation is the *gate keeper* between stages.

## Agent/API perspective
Agent runs scripts and *also* `validation_runs:create`. The two must always pair.

## Ontology perspective
- Entity: `ValidationRun`
- Invariants: every failed run has at least one entry in `failures[]`.

## Practice session
See `practice/nocobase/intermediate/06-validation-run-tracker.md`.

## Tool workflow
- NocoBase: `validation_runs` collection
- Plane: repair tickets
- Git/GitHub: CI sends events
- VS Code: tasks emit on run
- Obsidian: unvalidated practices dashboard
- Grafana: `delivery-validation-health`
- Telemetry: `validation_*`, `repair_*`
- Coding agent: self-reports

## References
- NocoBase Collections — https://docs.nocobase.com/handbook/collections — overview
