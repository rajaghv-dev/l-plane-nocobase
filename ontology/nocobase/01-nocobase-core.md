---
type: ontology
framework: nocobase
level: intermediate
stage: 10
domain: office
safe_domain: true
validated: true
---

# Ontology — NocoBase Core

## Entities

- `Application` — running NocoBase instance
- `Plugin` — feature unit, hot-loadable
- `Collection` — table + auto-generated UI/API
- `Field` — typed attribute of a collection
- `Relation` — typed link between collections
- `Role` — set of permissions
- `Permission` — (collection|page|action) × allow/deny + conditions
- `Page` — UI route composed of blocks
- `Block` — UI component (table, form, kanban, chart, markdown)
- `Workflow` — DAG of trigger/condition/action nodes
- `Run` — one workflow execution
- `Approval` — pause node with role + decision
- `AuditEvent` — append-only audit row

## Relationships

- `Application` has `Plugin`s
- `Collection` has `Field`s and `Relation`s
- `Page` references `Collection`s via `Block`s
- `Workflow` reads/writes `Collection`s; has `Run`s
- `Role` grants `Permission` on `Collection`/`Page`
- `AuditEvent` references any entity via `attributes`

## Events

- `audit_event` (envelope)
- `workflow_step_executed`, `workflow_run_completed`, `workflow_run_failed`
- `approval_requested`, `approval_granted`, `approval_denied`, `approval_timed_out`
- `ui_decision`

## Invariants

- Every record has `id`, `createdAt`, `updatedAt`, `createdBy`
- Append-only collections never lose rows (only via maintenance role + ticket)
- Approver is never the submitter

## Failure modes

- Plugin enable failure mid-migration
- DB lock during heavy workflow run
- ACL misconfiguration → over-broad access
- Workflow infinite loop without backoff

## Source-of-truth mapping

- Business state: Collection rows (NocoBase)
- Control plane: Workflow + Approval (NocoBase)
- Audit: `audit_events` (NocoBase)
- Operational: Application + Plugin + DB

## Cross-links

- [[../../concepts/nocobase/beginner/01-collections]]
- [[../../concepts/nocobase/intermediate/02-workflows-deep]]
- [[../../concepts/nocobase/intermediate/07-audit-events]]
- [[../integration/00-integration-core]]
