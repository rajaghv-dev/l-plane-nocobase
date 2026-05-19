---
type: example
framework: integration
level: intermediate
stage: 13
domain: legal-safe
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Legal-Safe Contract Intake (Process Only)

## Domain story
A team needs to *intake* contract requests for review. **No legal advice is produced**; the system only routes work, tracks SLAs, and audits decisions.

## Framework
Integration

## Level
Intermediate

## Concepts covered
- Plane intake form (issue creation)
- NocoBase routing workflow + approval
- SLA gauge + audit

## Files
- This file (configuration lives in tools).

## How to run
```bash
bash scripts/run-example.sh integrations 05-legal-safe-contract-intake
```

## How to validate
- Plane intake creates issue → NocoBase row → assigned reviewer.
- Reviewer approves/denies — only the *process*, not legal opinion.
- SLA panel shows time-to-first-touch.

## Telemetry
- `approval_*`, `audit_event`, latency histogram.

## Ontology map
- Entities: `IntakeRequest`, `Reviewer`, `Decision`, `SLA`.
- Invariants: decision must reference a process reason code (not legal text).

## Agent/API angle
Agent routes by metadata only. Never drafts legal text.

## Production-learning workflow
Plane intake → NocoBase routing → audit → Grafana SLA → Obsidian process reflection.

## Safe domain rules
- No legal advice, no client-confidential text in tickets.
- Use placeholder counterparties (`<counterparty_a>`).
- Decisions are "route to X" / "request more info" only.

## Tool workflow

### Plane
- Intake form / issue template.

### NocoBase
- Routing workflow + approval + SLA tracker.

### Git/GitHub
- Templates committed.

### VS Code
- Template editing.

### Obsidian
- Process reflection.

### Grafana
- SLA panel.

### Telemetry
- `approval_*`, `audit_event`.

### Coding agent
- Routes; never writes legal content.

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — overview
