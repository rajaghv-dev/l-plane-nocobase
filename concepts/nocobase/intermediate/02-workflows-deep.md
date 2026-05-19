---
type: lesson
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

# NocoBase Workflows (Deep)

Framework: NocoBase
Level: Intermediate

## One-line intuition
Workflows = directed graphs of `condition / query / action / branch / loop / approval / http / code` nodes with audited execution.

## Why this exists
Real processes are not one-step. You need branching, looping, retries, and traceability.

## First-principles explanation
- Trigger fires with `$context`
- Each step reads `$context` + previous outputs
- Branch + loop nodes change shape of the DAG
- Failure handling: retry/skip/fail with backoff

## Micro-concepts
- `$context.data`, `$context.user`, previous step outputs as variables
- conditional branches: `if/else`, `switch`
- parallel branches (where supported)

## UI view
Workflow editor. Click a node to inspect inputs/outputs.

## API / automation view
- HTTP request node calls external services.
- Code node runs JS within sandbox.

## Workflow view
Workflow == a *control program* that mutates collections and calls external systems.

## Telemetry view
- `workflow_step_executed` per node
- duration histograms per step type
- `workflow_run_failed` with failure node attribute

## Critical thinking
- When does a workflow grow too complex? (Heuristic: > 7 nodes; > 2 levels of nesting.)
- How do you test a workflow?
- When should logic move to a custom plugin instead?

## Systems thinking
Treat workflows as code: name them, version them, export them, review them.

## Agent/API perspective
Agent calls trigger workflow A; workflow A calls back agent (HTTP node) to validate; result stored in `agent_runs`.

## Ontology perspective
- Entities: `Workflow`, `Node`, `Edge`, `Run`, `StepExecution`
- Invariants: every run terminates; every step has a status.

## Practice session
See `practice/nocobase/intermediate/02-workflows-deep.md`.

## Tool workflow
- NocoBase: build workflow
- Git/GitHub: export JSON
- Plane: change ticket
- VS Code: review JSON
- Obsidian: workflow ontology
- Grafana: `workflow-execution`
- Telemetry: full event set
- Coding agent: callable HTTP step

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — concept
