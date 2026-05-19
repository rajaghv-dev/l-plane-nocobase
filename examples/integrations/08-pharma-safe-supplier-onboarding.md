---
type: example
framework: integration
level: intermediate
stage: 13
domain: pharma-safe
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Pharma-Safe Supplier Onboarding (Process Only)

## Domain story
A pharma operations group onboards suppliers — *administratively only*. **No regulatory claims, no product safety statements.**

## Framework
Integration

## Level
Intermediate

## Concepts covered
- Multi-step approval (procurement + quality)
- Document-checklist workflow
- Audit trail

## Files
- This file.

## How to run
```bash
bash scripts/run-example.sh integrations 08-pharma-safe-supplier-onboarding
```

## How to validate
- Onboarding workflow walks through procurement and quality approvers.
- Each step requires a checklist completion.
- Audit row per step.

## Telemetry
- `approval_*`, `workflow_step_executed`.

## Ontology map
- Entities: `Supplier`, `Checklist`, `Approval`, `Audit`.
- Invariants: every approval signed by a *different* approver.

## Agent/API angle
Agent never makes regulatory claims. It routes documents and tracks completeness.

## Safe domain rules
- No claims of efficacy or regulatory compliance in examples.
- Placeholder supplier names only.

## Tool workflow

### Plane
- Onboarding epic.

### NocoBase
- Workflow + approval.

### Git/GitHub
- Templates.

### VS Code
- Template editing.

### Obsidian
- Process reflection.

### Grafana
- Step latency.

### Telemetry
- `approval_*`.

### Coding agent
- Process router only.

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — overview
