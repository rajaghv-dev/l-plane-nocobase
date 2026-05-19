---
type: practice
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

# Practice — Wire Plane Observability

## Goal
Add three dashboards: process metrics, RED for API, webhook lag.

## Framework
Plane

## Level
Advanced

## Concept
See `concepts/plane/advanced/05-observability.md`.

## Setup
- Self-hosted Plane + Prometheus + Grafana.

## Exercise
- **Goal:** Three dashboards live.
- **First-principles question:** which signal is the *leading* indicator of trouble?
- **Action:**
  1. node-exporter on host → CPU, mem, disk.
  2. postgres-exporter → conns, locks.
  3. Plane API access logs → request latency histogram (RED).
  4. Webhook delivery timestamps → lag.
- **Expected result:** three dashboards with active panels.
- **Validation check:** load test → panels show change.
- **Common error:** missing scrape config.
- **Fix:** verify Prometheus targets `up`.
- **Telemetry event:** `audit_event` for dashboard creation.
- **Ontology note:** `Probe`, `Metric`, `Alert`.
- **Agent/API angle:** agent reads dashboard summary.
- **Domain example:** software-delivery — production-like ops.
- **What this teaches:** observability is design, not after.
- **Where this applies in production:** every running service.

## Tool workflow

### Plane
- N/A (subject).

### NocoBase
- Alert acks.

### Git/GitHub
- Dashboards as code.

### VS Code
- YAML editing.

### Obsidian
- Runbook.

### Grafana
- 3 dashboards.

### Telemetry
- Full stack.

### Coding agent
- Summary reader.

## Troubleshooting
- Targets `down` → fix network / firewall.

## References
- Grafana docs — https://grafana.com/docs/ — overview
