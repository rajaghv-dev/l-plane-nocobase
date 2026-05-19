---
type: lesson
framework: plane
level: intermediate
stage: 6
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Stage Tracking in Plane

Framework: Plane
Level: Intermediate

## One-line intuition
Each repository stage becomes a Plane *module* + matching *cycle* + matching `stage-NN` label.

## Why this exists
You want one durable representation of the staged journey across cycles, repo, and audit.

## First-principles explanation
- One module per stage = persistent theme
- One cycle per stage = time-boxed execution
- Stage label = retroactive identification

## Micro-concepts
- module name = `Stage NN — Name`
- cycle name same as module name
- label name = `stage-NN`

## UI view
Module → board view; cycle → burndown; label → filter.

## API / automation view
- Webhook on `cycle_completed` → trigger NocoBase `stage_completed` workflow.
- API to mark stage label on every issue under the cycle.

## Workflow view
Stage completion checklist:
- All issues `Done` or `Repair`-resolved
- `validation_passed` events recorded
- Stage report written
- Session memory updated

## Telemetry view
- `stage_started` on cycle start, `stage_completed` on close
- `validation_failed` aggregate per stage panel

## Critical thinking
- Why both module *and* cycle when one feels redundant?
- What if a stage spans multiple cycles?
- What's the cost of stage label drift?

## Systems thinking
Plane stage tracking is the *human* face; `.learning-session/` is the *machine* face; both must agree.

## Agent/API perspective
Agent reads cycle for *what* and module for *why*. Emits per-issue events.

## Ontology perspective
- Entities: `Stage` (module + cycle + label triple)
- Events: `stage_started`, `stage_completed`, `stage_blocked`

## Practice session
See `practice/plane/intermediate/02-stage-tracking.md`.

## Tool workflow
- Plane: module + cycle + label per stage
- Git/GitHub: milestone mirrors cycle
- NocoBase: `stage_runs` collection
- Obsidian: stage reflection note
- Grafana: `learning-stage-progress`
- Telemetry: `stage_*`
- Coding agent: stage-aware

## References
- Plane Cycles — https://docs.plane.so/core-concepts/cycles/cycles-overview — overview
