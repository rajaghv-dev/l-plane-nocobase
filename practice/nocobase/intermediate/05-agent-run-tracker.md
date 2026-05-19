---
type: practice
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

# Practice — `agent_runs` Tracker End-to-End

## Goal
Create `agent_runs` collection per schema and have the next agent run self-report into it.

## Framework
NocoBase

## Level
Intermediate

## Concept
See `concepts/nocobase/intermediate/05-agent-run-tracker.md`.

## Setup
- API token for the agent role (least privilege).
- Schema: `reports/schemas/agent-runs.schema.json`.

## Exercise
- **Goal:** A row appears in `agent_runs` for each run, with start + end fields.
- **First-principles question:** What happens if the agent crashes before writing the end row?
- **Action:**
  1. Create `agent_runs` collection mirroring schema.
  2. On agent start: POST a row with `status=started`.
  3. On agent end: PATCH row with `status=success/failure`, `duration_ms`, `git_commit_sha`.
  4. If crash: a sidecar reaper marks runs `status=stale` after 30 min.
- **Expected result:** Two rows after one normal run (start and end) collapsed into one; one `started` and one `stale` for a crash.
- **Validation check:** No `started` row older than 30 min.
- **Common error:** PATCH overwritten by parallel runs.
- **Fix:** scope by `correlation_id` + `event_id`.
- **Telemetry event:** `agent_run_started`, `agent_run_completed`, `agent_run_failed`.
- **Ontology note:** the row is the *durable* echo of the metric.
- **Agent/API angle:** agent's first action is always "open run row".
- **Domain example:** agent-operations — every code change tracked.
- **What this teaches:** durable agent accountability.
- **Where this applies in production:** every autonomous worker.

## Tool workflow

### NocoBase
- Collection per schema.

### Plane
- `agent_runs` ↔ Plane issue ids linked.

### Git/GitHub
- Commit SHA stored in row.

### VS Code
- Reaper script.

### Obsidian
- `agent-safety-review` dashboard.

### Grafana
- `agent-run-health` panel.

### Telemetry
- `agent_run_*`.

### Coding agent
- Self-reports start + end.

## Troubleshooting
- Stale rows pile up → tune reaper interval.

## References
- NocoBase Collections — https://docs.nocobase.com/handbook/collections — reference
