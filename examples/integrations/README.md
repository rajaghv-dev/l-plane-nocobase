# Integration Examples (Stage 8)

End-to-end examples that span at least three tools in the stack.

| # | Title | Domain | Tools |
|---|---|---|---|
| 01 | Plane Issue → NocoBase Record | office | Plane · NocoBase · Webhook |
| 02 | Git Validation Loop | software-delivery | GitHub Actions · NocoBase · Plane |
| 03 | Obsidian Doubt → Plane → NocoBase | agent-operations | Obsidian · Plane · NocoBase |
| 04 | End-to-End Telemetry to Grafana | software-delivery | Agent · Logs · Loki · Tempo · Grafana |

## Cross-cutting concerns

- **correlation_id** — created at the *planning* boundary; propagated through every downstream call.
- **Schemas** — all events conform to `reports/schemas/*.schema.json`.
- **Roles** — every agent uses a scoped role.
- **Evidence** — every closure links commit SHA + event id.

## Running

```bash
bash scripts/run-example.sh integrations <name>
```

## Validating

Each example documents its own validation. Common pattern:

1. Trigger the source event.
2. Observe target system has the mirrored row.
3. Confirm dashboard updates within 30s.
4. Confirm telemetry event in logs.
