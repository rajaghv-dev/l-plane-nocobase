---
type: domain
domain: compliance
safe_domain: true
stage: 10
---

# Compliance Domain

A safe domain for learning audit-heavy workflows: policies, evidence, attestations, retention.

## Entities

- `Policy` — versioned rule statement
- `Control` — implementation of one or more policies
- `Evidence` — artifact proving a control runs
- `Attestation` — periodic confirmation by a role
- `AuditEvent` — append-only log row
- `RetentionRule` — purge schedule

## Relationships

- `Policy` is implemented by `Control`s
- `Control` produces `Evidence` over time
- `Attestation` covers `Control`s and is signed by a `Role`
- `AuditEvent` references one of the above

## Events

- `policy_published`, `policy_deprecated`
- `evidence_attached`
- `attestation_signed`, `attestation_overdue`
- `retention_purge`

## Invariants

- Every active control has at least one evidence in the last attestation window
- Attestations are signed by a role allowed to attest
- Audit is append-only

## Failure modes

- Drift between control description and reality
- Stale evidence (older than policy window)
- Missing attestation signature

## Mapping to tools

| Concern | Tool |
|---|---|
| Policy doc | Git/Obsidian |
| Control record | NocoBase |
| Evidence | NocoBase + Git |
| Attestation | NocoBase Workflow + Approval |
| Audit | NocoBase `audit_events` |
| Dashboards | Grafana `workflow-audit`, `workflow-approvals` |

## Safe domain rules

- No regulated personal data, no specific legal advice.
- Use illustrative policies (e.g., "secrets rotation every 90 days").

## Cross-links

- [[../ontology-dashboard]]
- [[../mcp-agent/audit-map]]
- [[../mcp-agent/approval-map]]
- [[../dataview/domain-coverage]]
