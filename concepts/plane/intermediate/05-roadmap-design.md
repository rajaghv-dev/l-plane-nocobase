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

# Roadmap Design in Plane

Framework: Plane
Level: Intermediate

## One-line intuition
A roadmap is a *time × theme* view that turns modules and cycles into a believable plan.

## Why this exists
Backlogs lie about sequence. A roadmap forces explicit ordering.

## First-principles explanation
- Time axis = cycles
- Theme axis = modules
- Each cell = scope commitment (issues)

## Micro-concepts
- explicit dependencies between modules
- delivery confidence per cell (low/med/high)
- "we don't know yet" cells are legitimate

## UI view
Plane gantt over modules; or workspace gantt over projects.

## API / automation view
- Export issue/module/cycle data as JSON; render a roadmap view in Obsidian or Grafana.

## Workflow view
Quarterly cadence: refresh themes, re-confirm sequence, prune.

## Telemetry view
- `audit_event` on roadmap revision
- `stage_blocked` if a cell can't start

## Critical thinking
- Why are time-only roadmaps misleading?
- How do you handle dependencies between modules?
- When does "confidence" become hand-waving?

## Systems thinking
Roadmap is the *predictive* face of Plane; burndown is the *retrospective* face.

## Agent/API perspective
Agents read the roadmap to find next-ready themes/cycles; they should never reorder it.

## Ontology perspective
- Entities: `Roadmap`, `Cell` (theme × time)
- Invariants: a cell has 0+ committed issues; a blocked cell is explicitly marked

## Practice session
See `practice/plane/intermediate/05-roadmap-design.md`.

## Tool workflow
- Plane: gantt view
- Git/GitHub: roadmap export to repo
- NocoBase: `roadmap_revisions` collection
- Obsidian: roadmap snapshot
- Grafana: panel of delivered vs. planned per cycle
- Telemetry: `audit_event`
- Coding agent: read-only roadmap consumer

## References
- Marty Cagan — Product Operating Model — concept inspiration
- Plane Modules — https://docs.plane.so/core-concepts/modules/modules-overview — building blocks
