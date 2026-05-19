# Panel Map

Maps each Grafana panel to its datasource, event(s), and schema. Use this when wiring panels.

| Dashboard | Panel | Type | Datasource | Event/Metric | Schema |
|---|---|---|---|---|---|
| learning-stage-progress | Current stage | Stat | Postgres/file | `stage_started` | stage-progress |
| learning-stage-progress | Duration per stage | Bar | Postgres | `stage_started`/`stage_completed` | stage-progress |
| learning-stage-progress | % completed | Gauge | Postgres | `stage_completed` | stage-progress |
| learning-stage-progress | Stage history | Table | Postgres | `stage_*` | stage-progress |
| learning-doubts | Open doubts | Stat | Postgres | `doubt_opened` | learning-doubts |
| learning-doubts | Opened vs resolved | Time-series | Loki/Postgres | `doubt_opened`/`doubt_resolved` | learning-doubts |
| learning-doubts | Open by framework | Table | Postgres | `doubt_opened` | learning-doubts |
| agent-run-health | Runs 24h | Stat | Prometheus | `agent_run_started_total` | agent-runs |
| agent-run-health | Success rate | Gauge | Prometheus | `agent_run_completed_total`/`agent_run_failed_total` | agent-runs |
| agent-run-health | Failure reasons | Bar | Loki | `agent_run_failed.reason` | agent-runs |
| agent-run-health | Runs by hour | Heatmap | Prometheus | `agent_run_started_total` | agent-runs |
| agent-run-health | Last 10 runs | Table | Postgres | `agent_run_*` | agent-runs |
| delivery-validation-health | Pass rate | Gauge | Prometheus | `validation_passed`/`validation_failed` | validation-report |
| delivery-validation-health | Failures by stage | Bar | Loki | `validation_failed.stage` | validation-report |
| delivery-validation-health | Recent failures | Table | Loki | `validation_failed` | validation-report |
| workflow-approvals | Pending approvals | Stat | Postgres (NocoBase) | `approval_requested` | workflow-events |
| workflow-approvals | Approval latency | Histogram | Postgres | `approval_*` | workflow-events |
| workflow-approvals | By role | Table | Postgres | `approval_*` | workflow-events |
| workflow-execution | Steps executed | Time-series | Prometheus | `workflow_step_executed_total` | workflow-events |
| workflow-execution | Failures per workflow | Bar | Loki | `workflow_step_executed.status=failed` | workflow-events |
| workflow-execution | Recent runs | Table | Postgres | `workflow_step_executed` | workflow-events |
| workflow-audit | Per category | Time-series | Loki | `audit_event.category` | workflow-events |
| workflow-audit | Recent | Table | Postgres | `audit_event` | workflow-events |
| delivery-failure-repair | MTTR | Stat | Prometheus | `validation_failed`/`repair_event` | validation-report |
| delivery-failure-repair | Failure vs repair | Time-series | Loki | both | validation-report |
| delivery-failure-repair | Open items | Table | Postgres (NocoBase) | `repair_event.status=open` | validation-report |

## Variables

```text
$framework  = Plane | NocoBase | Integration | All
$stage      = 0..17 | All
$domain     = office | compliance | legal-safe | finance-safe | medical-safe | pharma-safe | agent-operations | software-delivery
$time_range = 1h | 24h | 7d | 30d
```

## Drill-down

Any panel with `correlation_id` should link to:

1. Loki — full log stream for the run.
2. Tempo — distributed trace.
3. NocoBase record — audit trail.
4. Plane issue — planning context.
