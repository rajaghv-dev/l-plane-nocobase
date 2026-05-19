---
type: example
framework: integration
level: intermediate
stage: 13
domain: medical-safe
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Medical-Safe Task Routing (No Diagnosis / No Treatment)

## Domain story
A clinic's *operations* team routes administrative tasks (appointment confirmations, supply restocks). **No diagnosis, no treatment, no clinical recommendation.** Only process.

## Framework
Integration

## Level
Intermediate

## Concepts covered
- Workflow routing on role
- Audit + retention rules
- Strict safe-domain boundary

## Files
- This file.

## How to run
```bash
bash scripts/run-example.sh integrations 07-medical-safe-task-routing
```

## How to validate
- Submit a task → routes to right role.
- Audit row created.
- *No* clinical content saved.

## Telemetry
- `audit_event`, role-routed events.

## Ontology map
- Entities: `OperationalTask`, `Role`, `Audit`.
- Invariants: any task body cannot contain medical-advice content (validate at intake).

## Agent/API angle
Agent enforces the safe-domain rule by rejecting payloads that match a clinical content rule.

## Safe domain rules
- No PHI in examples; placeholders only.
- No clinical decisions; only operations.
- Refuse any content asking for diagnosis or treatment.

## Tool workflow

### Plane
- Intake.

### NocoBase
- Routing + audit.

### Git/GitHub
- Templates committed.

### VS Code
- Template editing.

### Obsidian
- Process reflection.

### Grafana
- Routing latency.

### Telemetry
- `audit_event`.

### Coding agent
- Boundary enforcer.

## References
- NIST Privacy Framework — public — concept reference
