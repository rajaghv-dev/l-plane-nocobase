---
type: ontology
framework: integration
level: intermediate
stage: 10
domain: software-delivery
safe_domain: true
validated: true
---

# Ontology — Integration Core

The entities and edges that connect Plane, Git, NocoBase, Grafana, and Obsidian.

## Entities

- `LearningStage` — one of 0..17; ties Plane cycle + module + label
- `CorrelationId` — join key created at planning boundary
- `AgentRun` — coding-agent execution; durable in NocoBase
- `ValidationRun` — script/CI execution; durable in NocoBase
- `RepairIssue` — Plane issue auto-created on failure
- `Evidence` — Git commit SHA, NocoBase row id, dashboard panel
- `Reflection` — Obsidian note

## Relationships

- `LearningStage` is mirrored by Plane `(Module, Cycle, Label)`
- Plane `Issue` ↔ Git `Branch`/`PR` ↔ NocoBase `audit_events` row ↔ Obsidian `Reflection` (all share `CorrelationId`)
- `AgentRun` produces `Evidence` and may produce `Failure → RepairIssue`
- `ValidationRun` writes `validation_runs` row and may trigger `RepairIssue`

## Events

- `stage_started`, `stage_completed`, `stage_blocked`
- `agent_run_*`
- `validation_passed`, `validation_failed`, `repair_event`
- `audit_event`

## Invariants

- Every event carries `correlation_id`
- Every `RepairIssue` references a `validation_failed` event id
- Every closed Plane issue links at least one piece of `Evidence`

## Failure modes

- `correlation_id` lost between systems → unjoinable
- Webhook drops → planning ↔ delivery desync
- Audit row missing for an event → governance gap
- Repair issue created but no fix branch → repair rot

## Source-of-truth mapping

| Entity | Primary | Mirrors |
|---|---|---|
| `LearningStage` | `.learning-session/` | Plane (module+cycle+label), Grafana |
| `Issue` | Plane | NocoBase `plane_issues`, Git PR |
| `AgentRun` | NocoBase `agent_runs` | Loki, Tempo |
| `ValidationRun` | NocoBase `validation_runs` | Loki, CI logs |
| `Reflection` | Obsidian | Git |

## Cross-links

- [[../plane/01-plane-core]]
- [[../nocobase/01-nocobase-core]]
- [[../../telemetry/event-taxonomy]]
- [[../../telemetry/tracing-model]]
- [[../../dashboards/telemetry-map]]
