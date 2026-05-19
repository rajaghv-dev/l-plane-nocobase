# Telemetry Labs (Stage 9)

Four short labs that exercise the telemetry stack end-to-end.

| # | Lab | Time | Outcome |
|---|---|---|---|
| 01 | Emit and Verify | 30 min | One schema-valid event in Grafana |
| 02 | Correlation-id Join | 45 min | One id joins three systems |
| 03 | Failure → Repair | 60 min | Loop observed end-to-end |
| 04 | Alerting Rules | 75 min | Three Prometheus alerts with runbooks, fire-tested |

## Common prerequisites

- Stage 8 integration examples working (or at least `agent-run-emit.sh`).
- Python 3 + `jsonschema`.
- `jq`, `uuidgen`, `curl`.
- For Lab 04: Prometheus + Alertmanager + `amtool`.

## Order of operations

1. Lab 01 — focus on **shape**.
2. Lab 02 — focus on **join key**.
3. Lab 03 — focus on **lifecycle**.
4. Lab 04 — focus on **alerting hygiene**.

## Related

- `telemetry/event-taxonomy.md`
- `telemetry/logging-model.md`
- `telemetry/metrics-model.md`
- `telemetry/tracing-model.md`
- `dashboards/grafana/dashboard-ideas.md`
