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
---

# Example — <title>

## Domain story
2–4 lines of safe-domain context (no diagnosis, no legal advice, no financial advice).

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

## Telemetry
- Events emitted, dashboard, schema link

## Ontology map
- Entities, relationships, events

## Agent/API angle
What an agent would do here; permission scope; failure handling.

## Production-learning workflow
Plane issue → coding-agent task → Git patch → validation report → NocoBase record → Grafana dashboard → Obsidian reflection.

## References
- Title — URL — why useful
