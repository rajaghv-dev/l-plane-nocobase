---
type: example
framework: nocobase
level: intermediate
stage: 13
domain: compliance
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Compliance Control Tracker (NocoBase)

## Domain story
A safe-domain compliance team tracks policies → controls → evidence → attestations. No regulated content; illustrative policies only.

## Framework
NocoBase

## Level
Intermediate

## Concepts covered
- Collections + relations
- Workflow approval (attestation)
- `audit_events` append-only

## Files
- This file (NocoBase collections live in NocoBase).

## How to run
```bash
bash scripts/run-example.sh nocobase compliance-control-tracker
```

## How to validate
- Collections: `policies`, `controls`, `evidence`, `attestations`.
- Workflow: `attestation_due` triggers approval.
- Audit row per attestation.

## Telemetry
- `approval_*`, `audit_event`.

## Ontology map
- Entities: `Policy`, `Control`, `Evidence`, `Attestation`, `Role`.
- Invariants: an active control has evidence in the last attestation window.

## Agent/API angle
Agent monitors overdue attestations and proposes follow-up tasks.

## Production-learning workflow
NocoBase collections + workflow → Grafana attestation panel → Obsidian quarterly review.

## Tool workflow

### NocoBase
- 4 collections + 1 workflow.

### Plane
- Quarterly attestation epic.

### Git/GitHub
- Policy markdown.

### VS Code
- Markdown editing.

### Obsidian
- Quarterly review reflection.

### Grafana
- Overdue panel.

### Telemetry
- `audit_event`, `approval_*`.

### Coding agent
- Overdue reminder.

## References
- NIST SP 800-53 (public, illustrative) — concept reference
