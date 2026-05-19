---
type: domain
domain: office
safe_domain: true
stage: 10
---

# Office Team Domain

A safe domain for learning Plane + NocoBase: an internal operations team running tasks, requests, approvals, and reports.

## Entities

- `Employee` — person on the team
- `Task` — unit of work
- `Request` — submitted ask (e.g., access request, supply request)
- `Approval` — decision on a request
- `Audit` — append-only log
- `Tag` — categorical marker

## Relationships

- `Employee` owns `Task`
- `Request` requires `Approval` (0..n)
- `Task` and `Request` carry `Tag`s
- All entities produce `Audit` rows

## Events

- `task_created`, `task_completed`
- `request_submitted`, `approval_granted`, `approval_denied`, `approval_timed_out`
- `audit_event`

## Invariants

- Every approval has an actor different from the requester
- Audit rows are append-only

## Failure modes

- Approver out of office → escalation
- Cyclic request dependencies
- Tag drift (renamed tags break filters)

## Mapping to tools

| Concern | Tool |
|---|---|
| Planning | Plane |
| State of record | NocoBase |
| Audit | NocoBase `audit_events` |
| Dashboards | Grafana |
| Reflections | Obsidian |
| Artifacts | Git |

## Safe domain rules

- No real PII; use placeholders (`<employee_id>`).
- No client-confidential data.
- No financial or legal advice; only process examples.

## Cross-links

- [[../ontology-dashboard]]
- [[../mcp-agent/permission-map]]
- [[../mcp-agent/approval-map]]
- [[../dataview/domain-coverage]]
