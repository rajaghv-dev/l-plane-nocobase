---
type: practice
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

# Practice — Stage Module + Cycle + Label Triple

## Goal
Set up the stage-tracking triple for stages 6, 7, 8.

## Framework
Plane

## Level
Intermediate

## Concept
See `concepts/plane/intermediate/02-stage-tracking.md`.

## Setup
- Project `LRN`; label axis `stage/NN` defined.

## Exercise
- **Goal:** For each of stages 6/7/8: module `Stage NN — Name`, cycle of same name with 7-day window, label `stage/NN`.
- **First-principles question:** Why three artifacts for one stage?
- **Action:**
  1. Create modules.
  2. Create cycles with dates.
  3. Add `stage/NN` label to all issues touching that stage.
  4. Add a Grafana panel filter on `stage`.
- **Expected result:** filtering by `stage/06` brings module, cycle, and labelled issues in agreement.
- **Validation check:** webhook event `stage_started` fires when the cycle starts.
- **Common error:** missing label leaves issues invisible to dashboards.
- **Fix:** retag via API bulk update.
- **Telemetry event:** `stage_started`, `stage_completed`.
- **Ontology note:** `Stage = (Module, Cycle, Label)`.
- **Agent/API angle:** agent runs only against issues with `stage/<current>`.
- **Domain example:** software-delivery — quarterly milestone tracking.
- **What this teaches:** explicit redundancy aids cross-tool joins.
- **Where this applies in production:** any milestone-driven org.

## Tool workflow

### Plane
- Modules, Cycles, Labels.

### Git/GitHub
- Milestone matches cycle name.

### NocoBase
- `stage_runs` collection rows for 06/07/08.

### VS Code
- Bookmark module and cycle URLs.

### Obsidian
- Stage reflection scaffolds.

### Grafana
- `learning-stage-progress` updated.

### Telemetry
- `stage_*`.

### Coding agent
- Stage-aware filter.

## Troubleshooting
- Cycle missing in burndown → set `start_date` ≤ today.

## References
- Plane Cycles — https://docs.plane.so/core-concepts/cycles/cycles-overview — overview
