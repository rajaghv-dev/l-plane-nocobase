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

# Practice — Custom `agent-runs:start` and `:complete`

## Goal
Add custom actions on `agent_runs` enforcing transitions and emitting telemetry.

## Framework
NocoBase

## Level
Advanced

## Concept
See `concepts/nocobase/advanced/02-custom-api-endpoints.md`.

## Setup
- Plugin scaffold from practice 01.

## Exercise
- **Goal:** `/api/agent-runs:start` returns 201; `/api/agent-runs:complete` returns 200 only if the row is in `started`.
- **First-principles question:** what enforces the state machine?
- **Action:**
  1. Add `agent-runs:start` handler validating `correlation_id`, `agent`.
  2. Add `agent-runs:complete` requiring matching `event_id`.
  3. Reject calls when state ≠ allowed transition.
  4. Emit `agent_run_*` events to logs + `audit_events`.
- **Expected result:** invalid transitions → 422.
- **Validation check:** unit + integration tests pass.
- **Common error:** race condition on `:complete`.
- **Fix:** wrap in transaction + row lock.
- **Telemetry event:** `agent_run_*`.
- **Ontology note:** `AgentRun` state machine encoded.
- **Agent/API angle:** agent uses these instead of raw CRUD.
- **Domain example:** software-delivery — durable agent tracking.
- **What this teaches:** custom endpoints encode invariants.
- **Where this applies in production:** any domain that has transitions.

## Tool workflow

### NocoBase
- Plugin code.

### Git/GitHub
- Repo + tests.

### Plane
- Feature ticket.

### VS Code
- TS + tests.

### Obsidian
- API contract note.

### Grafana
- Endpoint latency.

### Telemetry
- `agent_run_*`.

### Coding agent
- Uses custom endpoints.

## Troubleshooting
- Race: parallel completes → row lock missing.

## References
- NocoBase Resources & Actions — https://docs.nocobase.com/development — reference
