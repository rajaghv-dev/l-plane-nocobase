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

# Practice — Group Issues by Module

## Goal
Use modules to track a *theme* across cycles.

## Framework
Plane

## Level
Beginner

## Concept
See `concepts/plane/beginner/05-modules.md`.

## Setup
- Project `LRN` with multiple cycles' worth of issues.

## Exercise
- **Goal:** Module `Telemetry Integration` collects every issue that touches telemetry.
- **First-principles question:** Why is "label" not enough to model a theme?
- **Action:**
  1. Create module `Telemetry Integration`.
  2. Attach all past issues tagged `telemetry`.
  3. Attach upcoming issues from future cycles.
  4. Monitor module status (planned/active/paused/completed).
- **Expected result:** Module shows progress independent of any single cycle.
- **Validation check:** module has > 1 issue across > 1 cycle.
- **Common error:** stuffing too many issues into one module.
- **Fix:** split into sub-modules or use a label.
- **Telemetry event:** `audit_event` `{category: module_status_change}`.
- **Ontology note:** `Module` ⟷ `Issue` is many-to-many; `Module` ⟷ `Cycle` is implicit.
- **Agent/API angle:** agent scoped by module covers a theme across stages.
- **Domain example:** project-tracking — initiative "Observability".
- **What this teaches:** orthogonal axes for theme and time.
- **Where this applies in production:** quarterly OKRs vs. weekly sprints.

## Tool workflow

### Plane
- Modules tab → Create.

### Git/GitHub
- Optional label `mod/telemetry`.

### NocoBase
- `features` collection mirrors modules.

### VS Code
- Bookmark module URL.

### Obsidian
- Module map page.

### Grafana
- Panel: issues per module per cycle.

### Telemetry
- `audit_event` on status changes.

### Coding agent
- Module-scoped agent batch jobs.

## Troubleshooting
- Module shows zero progress — check that issues have an estimable state-set.

## References
- Plane Modules — https://docs.plane.so/core-concepts/modules/modules-overview — overview
