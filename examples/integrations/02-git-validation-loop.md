---
type: example
framework: integration
level: intermediate
stage: 8
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Git Validation Loop

## Domain story
A PR merges; CI runs validation scripts; result lands in NocoBase `validation_runs`; failures create a Plane `kind/repair` issue.

## Framework
Integration

## Level
Intermediate

## Concepts covered
- GitHub Actions
- NocoBase API
- Plane API
- correlation_id propagation
- repair lifecycle

## Files
- `.github/workflows/validate-stage.yml` — CI workflow (existing in repo)
- `examples/integrations/_assets/post-validation-result.sh` — emit results
- `examples/integrations/_assets/create-repair-issue.sh` — create Plane repair issue

## How to run
On PR open / push the workflow runs. To test locally:
```bash
bash scripts/validate-stage.sh && bash examples/integrations/_assets/post-validation-result.sh passed
```

## How to validate
- Successful run: `validation_runs` row with `status=passed`; no Plane issue created.
- Failed run: `validation_runs` row with `status=failed`; Plane `kind/repair` issue created with the failures list in body.

## Telemetry
- `validation_passed/failed`
- `repair_event`
- `audit_event`

## Ontology map
- Entities: `ValidationRun`, `RepairIssue`
- Relationships: failed run → repair issue (1:1)
- Invariants: every failed run has exactly one open repair issue.

## Agent/API angle
The agent runs validations, posts results, opens repair issues, and links the agent run id.

## Production-learning workflow
Push → CI → validation → audit → repair (if needed) → reflection.

## Tool workflow

### Git/GitHub
- Action triggers on push and PR.

### Plane
- Repair issues auto-created.

### NocoBase
- `validation_runs`, `audit_events`.

### VS Code
- Tasks invoke the wrapper.

### Obsidian
- Unvalidated practice dashboard.

### Grafana
- `delivery-validation-health` + `delivery-failure-repair`.

### Telemetry
- `validation_*`, `repair_event`.

### Coding agent
- Runs wrapper; reports.

## References
- GitHub Actions — https://docs.github.com/actions — reference
- NocoBase API — https://docs.nocobase.com/handbook/data-source-main — reference
