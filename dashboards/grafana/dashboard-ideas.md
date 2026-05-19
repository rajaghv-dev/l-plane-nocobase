# Dashboard Ideas

Eight Grafana dashboards proposed. Each is a learning surface, not a vanity board.

---

## 1. `learning-stage-progress`

- **Purpose:** track stage completion and momentum.
- **Panels:**
  - Stat — current stage.
  - Bar chart — duration per stage.
  - Gauge — % stages completed.
  - Table — stage history (started, completed, status).
- **Source:** stage events + `stage-progress.schema.json`.

## 2. `learning-doubts`

- **Purpose:** keep open doubts visible.
- **Panels:**
  - Stat — open doubts.
  - Time-series — doubts opened vs. resolved.
  - Table — open doubts grouped by framework.
- **Source:** doubt events + `learning-doubts.schema.json`.

## 3. `agent-run-health`

- **Purpose:** monitor coding-agent reliability.
- **Panels:**
  - Stat — runs (24h).
  - Gauge — success rate.
  - Bar chart — failure reasons.
  - Heatmap — runs by hour of day.
  - Table — last 10 runs with `correlation_id`.
- **Source:** `agent_run_*` events + `agent-runs.schema.json`.

## 4. `delivery-validation-health`

- **Purpose:** track CI/validation outcomes per stage and per framework.
- **Panels:**
  - Stat — pass rate.
  - Bar chart — failures by stage.
  - Table — failed validations (latest).
- **Source:** `validation_*` events + `validation-report.schema.json`.

## 5. `workflow-approvals`

- **Purpose:** show NocoBase approval throughput and latency.
- **Panels:**
  - Stat — pending approvals.
  - Histogram — approval latency.
  - Table — approvals by role.
- **Source:** `approval_*` events + `workflow-events.schema.json`.

## 6. `workflow-execution`

- **Purpose:** show NocoBase workflow runs and step failures.
- **Panels:**
  - Time-series — steps executed.
  - Bar chart — failures per workflow.
  - Table — recent runs with status.
- **Source:** `workflow_step_executed`, `ui_decision`.

## 7. `workflow-audit`

- **Purpose:** show audit events for traceability.
- **Panels:**
  - Time-series — audit events per category.
  - Table — recent audit entries with actor + correlation_id.
- **Source:** `audit_event`.

## 8. `delivery-failure-repair`

- **Purpose:** show failure → repair cycle health (Plane ↔ Git ↔ NocoBase).
- **Panels:**
  - Stat — MTTR (mean time to repair).
  - Time-series — failure vs. repair events.
  - Table — open repair items linked to Plane issues.
- **Source:** `validation_failed`, `repair_event`.

---

## Cross-dashboard variables

- `framework` — Plane | NocoBase | Integration
- `stage` — 0..17
- `domain` — office | compliance | legal-safe | finance-safe | medical-safe | pharma-safe | agent-operations | software-delivery
- `time_range` — 24h | 7d | 30d
- `correlation_id` — for drill-down across dashboards

## Critical thinking prompts

- Which dashboard would page you at 3 am? Why?
- Which dashboard is for a learner, which for an operator, which for an auditor?
- Where do these dashboards lie if telemetry is missing?
