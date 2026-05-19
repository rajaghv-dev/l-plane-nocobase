---
type: practice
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

# Practice — Run a Stage as a Cycle

## Goal
Wrap the current learning stage in a Plane cycle and use the burndown.

## Framework
Plane

## Level
Beginner

## Concept
See `concepts/plane/beginner/04-cycles.md`.

## Setup
- Project `LRN` with issues from practice 03.

## Exercise
- **Goal:** Cycle `Stage 4 — Plane Beginner` runs to completion with burndown captured.
- **First-principles question:** Why does a flat burndown almost always mean something is hidden, not idle?
- **Action:**
  1. Create cycle with name above; pick 7-day window.
  2. Add `LRN-1..LRN-3` to the cycle.
  3. Work them daily; observe burndown.
  4. Close the cycle. Capture carry-over (if any) into a doubts list.
- **Expected result:** Cycle closed; burndown ends at zero; 0 carry-over if scope was right-sized.
- **Validation check:** screenshot or API export of the burndown.
- **Common error:** mid-cycle scope creep distorts burndown.
- **Fix:** never add scope mid-cycle; create a new cycle if it's truly needed.
- **Telemetry event:** `stage_started`, `stage_completed`.
- **Ontology note:** `Cycle` aggregates `Issues` over time.
- **Agent/API angle:** agent reads cycle membership at start; emits `agent_run_started` per issue with `correlation_id` = cycle id + issue id.
- **Domain example:** project-tracking — weekly delivery batch.
- **What this teaches:** time-boxing and honest scope.
- **Where this applies in production:** any sprint or training cohort.

## Tool workflow

### Plane
- Cycles → Create.

### Git/GitHub
- Milestone with the same name; pair PRs to issues.

### NocoBase
- `cycles` collection with start/end and outcome notes.

### VS Code
- Bookmark the cycle URL.

### Obsidian
- Reflection note `obsidian/reflections/stage-04.md`.

### Grafana
- Burndown panel from `audit_event` over time.

### Telemetry
- `stage_started` on cycle start, `stage_completed` on close.

### Coding agent
- Scope-aware planner reads cycle list.

## Troubleshooting
- Burndown looks wrong → check that issue estimates are set if you enable that field.

## References
- Plane Cycles — https://docs.plane.so/core-concepts/cycles/cycles-overview — overview
