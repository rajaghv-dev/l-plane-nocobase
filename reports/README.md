# Reports

JSON-schema contracts for everything emitted into dashboards or NocoBase audit. Stage 2 defines the shapes; later stages emit and consume them.

## Schemas

| Schema | Purpose | Owner |
|---|---|---|
| `agent-runs.schema.json` | One coding-agent invocation | agent |
| `validation-report.schema.json` | One validation run outcome | scripts/CI |
| `stage-progress.schema.json` | A stage transition | session-memory |
| `workflow-events.schema.json` | NocoBase workflow / approval / audit | NocoBase |
| `learning-doubts.schema.json` | Open/closed doubts | Obsidian/Plane |
| `domain-coverage.schema.json` | Domain → framework coverage | examples |

## Validation

```bash
bash scripts/validate-json-schemas.sh
```

The script parses each `*.schema.json` as JSON and reports `json-ok` or errors.

## Emit / consume

```text
emit:    coding-agent | script | NocoBase workflow | Obsidian template
consume: Grafana | NocoBase audit collections | Dataview dashboards
```

## Versioning

- Schemas are draft 2020-12.
- Breaking changes bump `$id` (`.../v2/agent-runs.schema.json`).
- Add `version` integer in the payload for forward-compat.

## Related

- [../telemetry/event-taxonomy.md](../telemetry/event-taxonomy.md)
- [../dashboards/telemetry-map.md](../dashboards/telemetry-map.md)
