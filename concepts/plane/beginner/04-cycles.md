---
type: lesson
framework: plane
level: beginner
stage: 4
domain: project-tracking
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Plane Cycles

Framework: Plane
Level: Beginner

## One-line intuition
A cycle is a time-boxed batch of issues — a sprint or learning iteration.

## Why this exists
Time-boxing forces prioritization. Without a cycle, work expands until ambition collides with reality.

## First-principles explanation
- Cycle = `start_date`, `end_date`, set of issues
- Issues can be in 0 or 1 cycle at a time
- Burndown shows committed vs. completed scope

## Micro-concepts
- current cycle / upcoming / draft / completed
- burndown — completed work over time
- carry-over — issues moved into the next cycle

## UI view
Project → Cycles → board / burndown.

## API / automation view
- `POST /projects/<id>/cycles/`
- Add issues with `POST /cycles/<id>/cycle-issues/`

## Workflow view
- Plan: pick top issues, set dates, set owners
- Execute: track burndown, surface blockers
- Close: review carry-over, write reflection

## Telemetry view
- `stage_started` / `stage_completed` for learning cycles
- `audit_event` for changes to scope mid-cycle (scope creep marker)

## Critical thinking
- Why are short cycles + small commitments often better than long ones?
- When does carry-over signal a plan problem vs. an estimation problem?
- What does a flat burndown tell you?

## Systems thinking
For this learning kit, one Plane cycle ≈ one stage. The cycle is the "container of evidence" for the stage report.

## Agent/API perspective
Agent reads cycle scope at start and emits `agent_run_started` per issue. End-of-cycle, agent attaches stage report.

## Ontology perspective
- Entities: `Cycle`, `Issue`, `CycleIssue`
- Events: `cycle_started`, `cycle_completed`, `scope_changed`
- Invariants: end_date > start_date; carry-over rate has a target

## Practice session
See `practice/plane/beginner/04-cycles.md`.

## Tool workflow
- Plane: create cycle, add issues
- Git/GitHub: milestone mirrors the cycle
- NocoBase: `cycles` audit
- Obsidian: cycle reflection per stage
- Grafana: burndown panel
- Telemetry: stage + audit events
- Coding agent: scope-aware planning

## References
- Plane Cycles — https://docs.plane.so/core-concepts/cycles/cycles-overview — concept overview
