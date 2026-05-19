---
type: example
framework: integration
level: intermediate
stage: 8
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — End-to-End Telemetry to Grafana

## Domain story
Agent runs a script; emits structured logs; Loki ingests; Grafana renders the run on the `agent-run-health` dashboard, joined with Tempo trace via `correlation_id`.

## Framework
Integration

## Level
Intermediate

## Concepts covered
- Structured logging (JSON)
- Loki ingestion (via Promtail / Alloy)
- Tempo + W3C `traceparent`
- Grafana dashboards

## Files
- `examples/integrations/_assets/agent-run-emit.sh` — bash sample emitter
- `dashboards/grafana/dashboard-ideas.md` — `agent-run-health`

## How to run
```bash
CORRELATION_ID=$(uuidgen) bash examples/integrations/_assets/agent-run-emit.sh
```

Pipe stdout to `promtail` (or `alloy`) so Loki receives the JSON.

## How to validate
- Loki query `{job="agent-run"} |= "agent_run_completed"` returns the event.
- Grafana panel `agent-run-health` shows the run within 30s.
- Tempo trace by `correlation_id` shows linked spans.

## Telemetry
- `agent_run_started`, `agent_run_completed`
- metric `agent_run_completed_total{result="success"}`

## Ontology map
- Entities: `AgentRun`, `Span`, `LogEvent`
- Invariants: every metric has a corresponding log event.

## Agent/API angle
Agent must include `correlation_id` and `traceparent` in every outgoing call.

## Production-learning workflow
Emit → ship → store → view.

## Tool workflow

### Git/GitHub
- Scripts in repo.

### Plane
- Linked issue.

### NocoBase
- `agent_runs` row.

### VS Code
- Promtail config in `.vscode/tasks.json` (optional).

### Obsidian
- Reflection note links the dashboard URL.

### Grafana
- `agent-run-health`.

### Telemetry
- Logs + metrics + trace.

### Coding agent
- Self-emits.

## References
- OpenTelemetry — https://opentelemetry.io/docs/ — reference
- Grafana Loki — https://grafana.com/docs/loki/latest/ — reference
