---
type: example
framework: integration
level: intermediate
stage: 8
domain: agent-operations
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Obsidian Doubt → Plane Issue → NocoBase Doubts

## Domain story
Open an Obsidian doubt note from the template. A script POSTs a matching Plane `kind/doubt` issue and a `doubts` row in NocoBase, all sharing one correlation id.

## Framework
Integration

## Level
Intermediate

## Concepts covered
- Obsidian + Templater (or manual)
- Plane API
- NocoBase API
- correlation_id as the join key

## Files
- `obsidian/templates/doubt-to-lesson.md` — Obsidian template
- `examples/integrations/_assets/sync-doubt.sh` — relay

## How to run
1. Create a doubt note from the template.
2. Run:
```bash
bash examples/integrations/_assets/sync-doubt.sh "obsidian/doubts/2026-05-19-plane-cycles-vs-modules.md"
```

## How to validate
- Plane issue created with `kind/doubt`.
- NocoBase `doubts` row created.
- Both reference the same `correlation_id`.
- `learning-doubts` dashboard panel increments.

## Telemetry
- `doubt_opened`
- `audit_event`

## Ontology map
- Entities: `Doubt` (Obsidian note + Plane issue + NocoBase row)
- Invariants: one doubt = one correlation_id across three tools.

## Agent/API angle
Agent can read open doubts to suggest tasks; cannot resolve them without human acceptance.

## Production-learning workflow
Doubt note → mirror to Plane → mirror to NocoBase → dashboards.

## Tool workflow

### Obsidian
- Daily-learning note links the new doubt.

### Plane
- `kind/doubt` issue.

### NocoBase
- `doubts` collection.

### Git/GitHub
- Doubts note committed.

### VS Code
- Snippet to invoke relay.

### Grafana
- `learning-doubts` panel.

### Telemetry
- `doubt_opened`.

### Coding agent
- Surfaces open doubts; never auto-resolves.

## References
- Obsidian Templater — https://silentvoid13.github.io/Templater/ — optional
- Plane Issues — https://docs.plane.so/core-concepts/issues/issues-overview — overview
