---
type: practice
framework: integration
level: advanced
stage: 9
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Lab — Alerting Rules That Don't Lie

## Goal
Define and validate three Prometheus alerting rules with explicit SLOs, runbooks, and a test that *fires* each rule once.

## Framework
Integration

## Level
Advanced

## Concept
- `telemetry/metrics-model.md` (SLO suggestions)
- `concepts/plane/advanced/05-observability.md`
- `reflections/banks/production-thinking.md`

## Setup
- Prometheus + Alertmanager + Grafana running.
- `examples/integrations/_assets/agent-run-emit.sh` available.
- `amtool` (Prometheus alert testing tool) installed.

## Exercise

- **Goal:** Three rules deployed and proven to fire under simulated load.
- **First-principles question:** What's the difference between a *symptom* alert and a *cause* alert? Which one pages a human?

### Rule 1 — Validation pass-rate dropped (symptom)

```yaml
# infra/prometheus/rules/validation.yml
groups:
- name: learning-validation
  rules:
  - alert: ValidationPassRateLow
    expr: |
      (
        sum(rate(validation_passed_total[1h]))
        /
        sum(rate(validation_passed_total[1h]) + rate(validation_failed_total[1h]))
      ) < 0.95
    for: 15m
    labels: { severity: warning, owner: "platform" }
    annotations:
      summary: "Validation pass rate < 95% for 15m"
      runbook: "obsidian://reflections/banks/production-thinking.md"
      dashboard: "grafana://d/delivery-validation-health"
```

### Rule 2 — Agent run failures spike (symptom)

```yaml
  - alert: AgentRunFailureSpike
    expr: |
      sum(rate(agent_run_failed_total[10m]))
        > 3 * sum(rate(agent_run_completed_total{result="success"}[1h]))
    for: 5m
    labels: { severity: critical, owner: "agents" }
    annotations:
      summary: "Agent failure rate is 3× the 1h baseline"
      runbook: "obsidian://mcp-agent/audit-map.md"
      dashboard: "grafana://d/agent-run-health"
```

### Rule 3 — Open doubts aged > 14 days (workflow lag)

```yaml
  - alert: AgedOpenDoubts
    expr: learning_open_doubts{age_bucket="gt_14d"} > 0
    for: 1h
    labels: { severity: info, owner: "learning" }
    annotations:
      summary: "There are open doubts older than 14 days"
      runbook: "obsidian://dataview/open-doubts.md"
```

## Action

1. Drop the YAML into your Prometheus rules dir; reload (`SIGHUP` or `curl -X POST .../reload`).
2. `amtool check-rules infra/prometheus/rules/validation.yml` → must return `ok`.
3. Simulate firing:
   - **Rule 1:** post 20 `validation_failed` events.
   - **Rule 2:** post 10 `agent_run_failed` events back-to-back.
   - **Rule 3:** insert a doubt row with `opened_at` 20 days ago.
4. Observe alerts in Alertmanager; confirm Slack/email/issue routing.
5. Resolve each; confirm alert clears.

## Expected result

Three alerts fire and clear independently. Each carries a `runbook` and a `dashboard` annotation.

## Validation check

- `amtool check-rules` passes.
- Each alert appears in Alertmanager within the `for:` window.
- Each clears within 5m of remediation.

## Common errors

- `for:` too short → flapping alerts.
- Missing `severity` label → routing breaks.
- Alert text without runbook link → toxic alerts.

## Fix

- Tune `for:` to match real-world variance.
- Add label defaults at the routing tree (not the rule).
- Reject any alert PR without a `runbook` annotation.

## Telemetry

- `audit_event.category=alert_fired/cleared`
- Linked to the underlying metric / event types.

## Ontology

- Entities: `Alert`, `Rule`, `Runbook`, `SLO`.
- Invariants: every alert has an owner, runbook, dashboard.

## Agent/API angle

The agent can *propose* alerts (PRs to the rules dir), *test* them (via `amtool`), and *route* fires to Plane (`kind/repair` issue). The agent never *silences* a firing alert without an approval.

## Domain example

`software-delivery` — production-grade alerting habits applied to a learning environment.

## What this teaches

Symptom alerts page humans; cause alerts go to dashboards. Toxic alerts (no runbook, no owner, no SLO) get rejected at PR time.

## Where this applies in production

Every on-call rotation.

## Tool workflow

### Git/GitHub
- `infra/prometheus/rules/*.yml` committed; PR includes `amtool` output.

### Plane
- Alert → `kind/repair` issue with severity label.

### NocoBase
- `alerts` collection + `audit_events` per fire/clear.

### VS Code
- YAML lint task.

### Obsidian
- Runbook per alert.

### Grafana
- Alert list panel pinned next to RED dashboards.

### Telemetry
- `audit_event.category=alert_*`.

### Coding agent
- Proposes; never auto-silences.

## Troubleshooting

- Alert fires but no notification: check Alertmanager routes.
- Alert never fires: confirm scrape works (`/targets`).
- Flapping: increase `for:`; smooth metric source.

## References

- Prometheus Alerting — https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/ — reference
- Alertmanager — https://prometheus.io/docs/alerting/latest/alertmanager/ — reference
- Google SRE Book — https://sre.google/books/ — concept
