# Telemetry Map

Maps telemetry events to dashboards, schemas, and learning surfaces.

## Event → Dashboard

| Event | Grafana dashboard | Obsidian dashboard | Schema |
|---|---|---|---|
| `stage_started` | `learning-stage-progress` | `stage-progress.md` | `stage-progress.schema.json` |
| `stage_completed` | `learning-stage-progress` | `stage-progress.md` | `stage-progress.schema.json` |
| `validation_passed` | `delivery-validation-health` | `unvalidated-practices.md` | `validation-report.schema.json` |
| `validation_failed` | `delivery-validation-health` | `unvalidated-practices.md` | `validation-report.schema.json` |
| `agent_run_started` | `agent-run-health` | `agent-safety-review.md` | `agent-runs.schema.json` |
| `agent_run_completed` | `agent-run-health` | `agent-safety-review.md` | `agent-runs.schema.json` |
| `agent_run_failed` | `agent-run-health` | `agent-safety-review.md` | `agent-runs.schema.json` |
| `approval_requested` | `workflow-approvals` | — | `workflow-events.schema.json` |
| `approval_granted` | `workflow-approvals` | — | `workflow-events.schema.json` |
| `approval_denied` | `workflow-approvals` | — | `workflow-events.schema.json` |
| `workflow_step_executed` | `workflow-execution` | — | `workflow-events.schema.json` |
| `audit_event` | `workflow-audit` | — | `workflow-events.schema.json` |
| `doubt_opened` | `learning-doubts` | `open-doubts.md` | `learning-doubts.schema.json` |
| `doubt_resolved` | `learning-doubts` | `open-doubts.md` | `learning-doubts.schema.json` |
| `repair_event` | `delivery-failure-repair` | — | `validation-report.schema.json` |
| `ui_decision` | `workflow-execution` | — | `workflow-events.schema.json` |

## Correlation

Every event carries `correlation_id` so:

- Plane issue id → coding-agent run → Git commit → validation report → NocoBase record → Obsidian reflection
can be reassembled across systems.

## Pipeline (logical)

```text
emit  → app/agent/script
ship  → JSON log to disk / OTLP collector
store → NocoBase audit collection + Prometheus / Loki / Tempo
view  → Grafana + Obsidian Dataview
```

## Schemas

All event JSON shapes live under `reports/schemas/`. Validation script `scripts/validate-json-schemas.sh` parses them.
