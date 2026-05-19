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

# Practice — Wire the Personal Learning Tracker

## Goal
Make Plane your personal learning OS: every concept, doubt, and reflection is a Plane issue with evidence.

## Framework
Plane

## Level
Beginner

## Concept
See `concepts/plane/beginner/07-personal-learning-tracker.md`.

## Setup
- Practices 01–06 done.

## Exercise
- **Goal:** Stage 4 ends with all concept/practice issues closed, doubts captured, reflection written.
- **First-principles question:** What goes into "Done" that cannot be in "Reflecting"?
- **Action:**
  1. Create one issue per concept and practice for Stage 4. Label appropriately.
  2. For every doubt that pops up, create a `doubt` issue; link the Obsidian note path in the description.
  3. Walk every issue through the seven states.
  4. Close cycle, write the stage reflection (`obsidian/reflections/stage-04.md`).
- **Expected result:** All issues closed; doubts list non-empty (it should be, you're learning); reflection saved.
- **Validation check:** `Stuck` view returns 0 issues at end of cycle.
- **Common error:** skipping the `Repair` state when a validation fails.
- **Fix:** when a validation fails, move the issue to `Repair`, fix, move forward — never back to `Done` directly.
- **Telemetry event:** `doubt_opened`, `doubt_resolved`, `repair_event`, `stage_completed`.
- **Ontology note:** `LearningIssue` is a specialization of `Issue` with a richer state-set.
- **Agent/API angle:** an `agent-task`-labeled issue is the contract handed to a coding agent.
- **Domain example:** project-tracking — onboarding a new hire.
- **What this teaches:** evidence-bound personal learning.
- **Where this applies in production:** every team has a personal-learning quadrant; few formalize it.

## Tool workflow

### Plane
- All seven states, six labels, modules per stage.

### Git/GitHub
- Branch per issue; PR description contains issue id and validation evidence.

### NocoBase
- `doubts`, `repairs`, `reflections` collections mirror Plane.

### VS Code
- Tasks: `Validate Stage`, `Run Example`.

### Obsidian
- Daily-learning, doubts, reflections.

### Grafana
- `learning-stage-progress`, `learning-doubts`.

### Telemetry
- `stage_*`, `doubt_*`, `validation_*`.

### Coding agent
- Picks issues only with `agent-task` label; emits `agent_run_*` with `correlation_id` = Plane issue id.

## Troubleshooting
- Drifting workflow → run `bash scripts/validate-stage.sh` weekly.

## References
- Plane docs — https://docs.plane.so/ — overview
