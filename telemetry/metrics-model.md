# Metrics Model

Prometheus-style metrics. Names follow `<system>_<subject>_<verb>_<unit>`.

## Counters

| Name | Labels | Description |
|---|---|---|
| `learning_stage_started_total` | `stage`,`actor` | Stage start count |
| `learning_stage_completed_total` | `stage`,`actor` | Stage completion count |
| `learning_doubt_opened_total` | `framework` | Doubts opened |
| `learning_doubt_resolved_total` | `framework` | Doubts resolved |
| `agent_run_started_total` | `agent`,`framework` | Agent runs started |
| `agent_run_completed_total` | `agent`,`framework`,`result` | Agent runs completed |
| `agent_run_failed_total` | `agent`,`framework`,`reason` | Agent run failures |
| `validation_passed_total` | `stage`,`script` | Validation success count |
| `validation_failed_total` | `stage`,`script`,`reason` | Validation failure count |
| `workflow_step_executed_total` | `workflow`,`status` | NocoBase workflow steps |
| `approval_requested_total` | `workflow`,`role` | Approvals requested |
| `approval_granted_total` | `workflow`,`role` | Approvals granted |
| `approval_denied_total` | `workflow`,`role` | Approvals denied |
| `repair_event_total` | `framework`,`stage` | Repair events |

## Gauges

| Name | Labels | Description |
|---|---|---|
| `learning_open_doubts` | `framework` | Currently open doubts |
| `learning_current_stage` | — | Current stage id |
| `workflow_pending_approvals` | `workflow` | Pending approvals |
| `agent_run_in_progress` | `agent` | Active agent runs |

## Histograms

| Name | Labels | Unit | Description |
|---|---|---|---|
| `agent_run_duration_seconds` | `agent`,`result` | seconds | Agent run latency |
| `validation_duration_seconds` | `script` | seconds | Validation latency |
| `approval_latency_seconds` | `workflow` | seconds | Time-to-approve |
| `workflow_step_duration_seconds` | `workflow`,`step` | seconds | Workflow step latency |
| `api_call_duration_seconds` | `service` | seconds | Outbound API latency |

## Label rules

- Cardinality first — never use `correlation_id` or user ids as a label.
- Use enums for `framework`, `result`, `reason`, `status`.
- `stage` is `0..17` only.

## Service-level objectives (suggested)

- Validation pass rate ≥ 95 % rolling 7d.
- Agent run success rate ≥ 85 % rolling 7d.
- Approval p95 latency ≤ 24 h (intermediate stages); ≤ 1 h (advanced workflows).
- Doubts > 14 days old = 0.

## Anti-patterns

- High-cardinality labels (user ids, ULIDs).
- Mixing units (seconds vs ms) in the same metric.
- Counters that decrement — use gauges instead.
