---
type: agent-map
stage: 10
domain: agent-operations
---

# Approval Map

Where humans must explicitly approve agent action.

## Approval surfaces

| Action | Approver role | Tool/route |
|---|---|---|
| `git_push` to main | `code-reviewer` | GitHub PR review |
| `nocobase_delete_row` | `lead` | NocoBase Workflow Approval |
| `plane_close_issue` w/o evidence | `lead` | Workflow |
| `agent-task-publisher` token rotation | `admin` | NocoBase ACL |
| Production deploy | `ops-lead` | CI manual gate |

## Decision contract

- Approver must add a comment.
- Auto-deny after `approval_timed_out` to a fail-safe state.
- Approver ≠ submitter (enforced).

## Telemetry

- `approval_requested`
- `approval_granted` / `approval_denied` / `approval_timed_out`

## Failure modes

- Approver unavailable → escalation policy
- Self-approval attempt → blocked by condition
- Approval bypass via direct DB write → blocked by ACL + audit trigger

## Cross-links

- [[permission-map]]
- [[audit-map]]
- [[../../telemetry/event-taxonomy]]
- [[../../dashboards/grafana/dashboard-ideas]]
