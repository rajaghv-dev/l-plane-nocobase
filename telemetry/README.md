# Telemetry

Telemetry is treated as a first-class control plane signal, not a side-effect. The repo defines:

- **Events** ([event-taxonomy.md](event-taxonomy.md)) — discrete things that happened.
- **Logs** ([logging-model.md](logging-model.md)) — JSON record shape.
- **Metrics** ([metrics-model.md](metrics-model.md)) — Prometheus-style counters/gauges/histograms.
- **Traces** ([tracing-model.md](tracing-model.md)) — spans joined by `correlation_id`.

## Goal

Make every learning action observable so dashboards, reports, and Obsidian reflections share the same truth.

## Categories

- `learning` — stage progress, doubts, reflections
- `agent_run` — coding-agent lifecycle
- `validation` — script / CI / Plane validation
- `workflow` — NocoBase workflow step execution
- `approval` — NocoBase approvals
- `audit` — security/compliance trail
- `api_call` — outbound API usage
- `ui_decision` — UI form/page decisions captured for replay
- `failure` — error events
- `repair` — fix events bound to a failure

## Cross-system join key

`correlation_id` — ULID/UUID. Created at the **planning** boundary (Plane issue / new doubt) and propagated end-to-end.

## Source of truth

- Schemas → [../reports/](../reports/) `*.schema.json`
- Mapping to dashboards → [../dashboards/telemetry-map.md](../dashboards/telemetry-map.md)
