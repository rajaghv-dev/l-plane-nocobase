---
type: lesson
framework: plane
level: intermediate
stage: 6
domain: project-tracking
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Plane Issue Taxonomy

Framework: Plane
Level: Intermediate

## One-line intuition
Use a *controlled* set of labels + states + priorities so issues describe themselves to humans and agents.

## Why this exists
Free-text-only issues are unsearchable, unscorable, and unautomatable.

## First-principles explanation
- States = workflow position
- Labels = orthogonal categorical tags
- Priority = ordering signal
- Type-of-work label = `lesson | practice | doubt | repair | agent-task | reflection`
- Domain label = `office | compliance | software-delivery | ...`
- Stage label = `stage-04 ... stage-17`

## Micro-concepts
- label cardinality budget — keep < 30 active labels
- naming convention — `<axis>/<value>` for nested labels (`mod/telemetry`)
- decommissioning — archive old labels rather than reuse

## UI view
Project settings → Labels.

## API / automation view
- `GET /projects/<id>/labels/`
- Webhook payload includes label list per issue.

## Workflow view
Agent picks tasks by `agent-task` label; dashboards group by `stage-*`.

## Telemetry view
- `audit_event` on label changes; useful as a *retag* signal
- panel for label distribution

## Critical thinking
- When do labels become a substitute for missing fields?
- What's the right number of stage labels?
- How do you detect "label rot"?

## Systems thinking
Labels are part of your ontology vocabulary; treat them like a typed enum.

## Agent/API perspective
Agents must read labels, not titles, when deciding ownership.

## Ontology perspective
- Entities: `Label`, `LabelAxis`
- Invariants: each `LabelAxis` defines a set; an issue carries 0..1 from each axis

## Practice session
See `practice/plane/intermediate/01-issue-taxonomy.md`.

## Tool workflow
- Plane: standardize labels
- Git/GitHub: PR template references labels
- NocoBase: store label dictionary as a collection
- Obsidian: label inventory page
- Grafana: distribution panel
- Telemetry: `audit_event` on retag
- Coding agent: label-gated selection

## References
- Plane Labels — https://docs.plane.so/core-concepts/issues/issues-overview — overview
