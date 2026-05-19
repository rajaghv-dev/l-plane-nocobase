---
type: example
framework: integration
level: intermediate
stage: 13
domain: finance-safe
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Finance-Safe Purchase Request Workflow

## Domain story
Internal team processes purchase requests with thresholds and approvers. **No financial advice produced**; the system tracks process + audit only.

## Framework
Integration

## Level
Intermediate

## Concepts covered
- Threshold-based approval branching
- NocoBase workflow with conditions
- Audit trail per decision

## Files
- This file.

## How to run
```bash
bash scripts/run-example.sh integrations 06-finance-safe-purchase-requests
```

## How to validate
- Submit request below threshold → auto-approved by `team-lead`.
- Submit above threshold → requires `finance-officer` (safe role name).
- Audit row per decision.

## Telemetry
- `approval_*`, `audit_event` with threshold buckets.

## Ontology map
- Entities: `PurchaseRequest`, `Threshold`, `Approver`, `Decision`.
- Invariants: amounts ≥ threshold need extra approval.

## Agent/API angle
Agent routes by amount; never recommends purchases.

## Production-learning workflow
Plane intake → NocoBase routing → audit → Grafana approval latency.

## Safe domain rules
- No real account numbers, no advice on tax/investment.
- Use placeholder amounts and vendors.

## Tool workflow

### Plane
- Intake form.

### NocoBase
- Threshold workflow + approval.

### Git/GitHub
- Templates.

### VS Code
- Template editing.

### Obsidian
- Process reflection.

### Grafana
- Approval latency.

### Telemetry
- `approval_*`.

### Coding agent
- Routes; never advises.

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — overview
