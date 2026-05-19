---
type: example
framework: # plane | nocobase | integration
level: # beginner | intermediate | advanced
stage: # 0..17
domain: # office | compliance | ...
safe_domain: # true | false
validated: false
telemetry_referenced: # true | false
agent_angle: # true | false
references_present: # true | false
risky_actions: # true | false
---

# Example — <title>

## Domain story
2–4 lines of safe-domain context.

## Framework
Plane / NocoBase / Integration

## Level
Beginner / Intermediate / Advanced

## Concepts covered
- concept 1
- concept 2

## Files
- `<path1>` — what it contains
- `<path2>` — what it contains

## How to run
```bash
bash scripts/run-example.sh <framework> <name>
```

## How to validate
- Step 1 — observable result
- Step 2 — telemetry/audit evidence
- Step 3 — Plane issue closed / NocoBase audit record present

## Telemetry
Events, dashboard, schema link.

## Ontology map
Entities, relationships, events, invariants, failure modes.

## Agent/API angle
Permission scope, tools an agent may call, evidence to attach.

## Production-learning workflow
End-to-end: Plane → agent → Git → validation → NocoBase → Grafana → Obsidian.

## Tool workflow

### Git/GitHub
Branch / PR / template / validations.

### Plane
Issue, cycle, label, state.

### NocoBase
Collection, workflow, approval.

### VS Code
Task to run.

### Obsidian
Reflection note, ontology page.

### Grafana
Dashboard panel, metric, schema.

### Telemetry
Events emitted, correlation_id, attributes.

### Coding agent
Permission scope, tools, evidence.

## References
- Title — URL — why useful
