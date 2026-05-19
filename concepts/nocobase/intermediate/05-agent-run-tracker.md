---
type: lesson
framework: nocobase
level: intermediate
stage: 7
domain: agent-operations
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Agent-Run Tracker Collection

Framework: NocoBase
Level: Intermediate

## One-line intuition
Every coding-agent run is one row in `agent_runs` — the audit and dashboard backbone.

## Why this exists
Agents act on behalf of humans. You need a single, queryable, durable record.

## First-principles explanation
- Fields: `agent`, `framework`, `stage`, `correlation_id`, `plane_issue_id`, `status`, `duration_ms`, `tokens_in/out`, `git_commit_sha`, `failure_reason`
- One row per run
- Indexed by `correlation_id` and `plane_issue_id`

## Micro-concepts
- run lifecycle: `started → success/failure/repair_requested`
- linked evidence: commit SHA, Plane issue, NocoBase audit, Obsidian reflection

## UI view
Page `Agent Runs` — table grouped by `status` + drill-down to evidence.

## API / automation view
- `agent_runs:create` at run start
- `agent_runs:update` at run end with timing and evidence
- Conform to `reports/schemas/agent-runs.schema.json`

## Workflow view
A workflow triggers on `agent_run_failed` to create a `repair` Plane issue.

## Telemetry view
- `agent_run_*` events emitted by the agent
- panel `agent-run-health`

## Critical thinking
- Why store in NocoBase when telemetry already flows to Prometheus?
- What's the right retention period?
- How do you handle agents calling agents?

## Systems thinking
`agent_runs` is the *durable* face of agent activity, complementing time-series metrics.

## Agent/API perspective
Agents must *self-report* — start/end — with the row id. Hooks/sidecars can fill gaps.

## Ontology perspective
- Entity: `AgentRun`
- Invariants: every run terminates with success/failure/repair_requested.

## Practice session
See `practice/nocobase/intermediate/05-agent-run-tracker.md`.

## Tool workflow
- NocoBase: `agent_runs` collection
- Plane: linked issue
- Git/GitHub: commit SHA evidence
- VS Code: agent hook config
- Obsidian: agent-safety review
- Grafana: `agent-run-health`
- Telemetry: `agent_run_*`
- Coding agent: starts + closes own row

## References
- NocoBase Collections — https://docs.nocobase.com/handbook/collections — overview
