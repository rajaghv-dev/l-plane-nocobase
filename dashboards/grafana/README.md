# Grafana

Grafana is the production-style telemetry cockpit. This folder describes dashboard ideas and a panel ↔ event map. JSON dashboard exports are not committed by default; learners build them locally and document parameters here.

## Layout

- [dashboard-ideas.md](dashboard-ideas.md) — named dashboards with purpose and key panels.
- [panel-map.md](panel-map.md) — panel → datasource → event/metric mapping.

## Data sources (recommended)

- **Prometheus** — `learning_*`, `agent_*`, `workflow_*` metrics.
- **Loki** — JSON logs from agent runs, scripts, NocoBase workflows.
- **Tempo / Jaeger** — distributed traces, joined via `correlation_id`.
- **Postgres** (NocoBase) — direct SQL panels for collections (`agent_runs`, `validation_runs`, `approvals`).

## Naming convention

`learning-*`, `agent-*`, `workflow-*`, `delivery-*` (see [../README.md](../README.md)).

## Folder structure inside Grafana

```text
Learning Repo
├── Learning
├── Agents
├── Workflow
└── Delivery
```

## Related

- [../../telemetry/event-taxonomy.md](../../telemetry/event-taxonomy.md)
- [../telemetry-map.md](../telemetry-map.md)
- [../../reports/README.md](../../reports/README.md)
