# Dashboards

Visual cockpit for the learning repo. Three surfaces:

- **Grafana** (`grafana/`) — production-style telemetry, agent runs, validation, workflow.
- **Obsidian Dataview** (`../obsidian/dataview/`) — learner-facing dashboards over local notes.
- **Markdown maps** (`learning-metrics.md`, `telemetry-map.md`) — dashboard ideas and event-to-panel cross-references.

## Goals

- Make stage progress observable.
- Surface agent run / validation health.
- Reveal workflow + approval bottlenecks (NocoBase).
- Show Plane planning vs. Git delivery vs. NocoBase audit alignment.
- Highlight unvalidated practices and open doubts.

## Dashboard naming convention

- `learning-*` — learner-facing metrics (stage progress, doubts, reflections)
- `agent-*` — agent run health
- `workflow-*` — NocoBase workflows / approvals / audit
- `delivery-*` — Plane → Git → NocoBase delivery loop

## Source of truth

| Signal | Source |
|---|---|
| Stage progress | `.learning-session/stage-history.md` + `reports/schemas/stage-progress.schema.json` |
| Agent runs | NocoBase `agent_runs` collection + `reports/schemas/agent-runs.schema.json` |
| Validation | CI / scripts + `reports/schemas/validation-report.schema.json` |
| Workflow events | NocoBase audit + `reports/schemas/workflow-events.schema.json` |
| Domain coverage | examples + `reports/schemas/domain-coverage.schema.json` |
| Doubts | Obsidian doubts + `reports/schemas/learning-doubts.schema.json` |

## Related

- [telemetry/event-taxonomy.md](../telemetry/event-taxonomy.md)
- [reports/README.md](../reports/README.md)
- [obsidian/dashboard.md](../obsidian/dashboard.md)
