---
type: lesson
framework: plane
level: advanced
stage: 11
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Plane Observability

Framework: Plane
Level: Advanced

## One-line intuition
You need to see Plane's *processes*, its *requests*, its *queues*, and the *webhook lag* — separately.

## Why this exists
Without observability, every incident is a guess.

## First-principles explanation
- App logs (api, web, worker) → Loki
- Process metrics → Prometheus
- Postgres + Redis exporters
- Webhook delivery histogram
- p95 request latency

## Micro-concepts
- USE method (Utilization, Saturation, Errors)
- RED method (Rate, Errors, Duration)
- SLI / SLO

## UI view
Grafana dashboards.

## API / automation view
- `/healthz` probes
- log/metric scraping endpoints

## Workflow view
Incident response runbook references dashboards.

## Telemetry view
- request latency histogram (RED)
- worker queue depth
- webhook delivery lag

## Critical thinking
- Which alert pages oncall? Which doesn't?
- Where is alerting noisy?
- What's your error-budget policy?

## Systems thinking
Observability is *operational truth*. Without it, planning is fiction.

## Agent/API perspective
Agents read dashboards (via HTTP or summary endpoint); never page humans directly.

## Ontology perspective
- Entities: `Probe`, `Metric`, `Alert`, `SLO`
- Invariants: every SLO has an owner

## Practice session
See `practice/plane/advanced/05-observability.md`.

## Tool workflow
- Plane: dashboards + alerts
- NocoBase: alert acks
- Git/GitHub: dashboards as code
- VS Code: alert rules YAML
- Obsidian: runbook
- Grafana: full setup
- Telemetry: full stack
- Coding agent: summary reader

## References
- Google SRE Book — https://sre.google/books/ — concept
