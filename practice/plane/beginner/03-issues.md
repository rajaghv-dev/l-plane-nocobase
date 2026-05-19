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

# Practice — Create and Move Issues

## Goal
Create three issues, move them through states, and capture each transition as telemetry.

## Framework
Plane

## Level
Beginner

## Concept
See `concepts/plane/beginner/03-issues.md`.

## Setup
- Project `LRN` from practice 02.
- Webhook endpoint (local NocoBase or webhook.site) for capture.

## Exercise
- **Goal:** Issues `LRN-1`, `LRN-2`, `LRN-3` reach state `Reflecting` with evidence links.
- **First-principles question:** What does "Done" mean if you cannot point at evidence?
- **Action:**
  1. `LRN-1` — lesson: "Read concepts/plane/beginner/01-workspaces.md".
  2. `LRN-2` — practice: "Run practice/plane/beginner/01".
  3. `LRN-3` — reflection: "Write reflection note".
  4. Move each through Studying → Practising → Validating → Reflecting → Done.
  5. Add a Git commit SHA to the issue description as evidence.
- **Expected result:** All three close with linked commit SHA.
- **Validation check:** webhook log contains state-change events for each issue.
- **Common error:** moving to Done without evidence — fail the practice.
- **Fix:** re-open, link a commit, then close.
- **Telemetry event:** `audit_event` `{category: issue_state_change}`.
- **Ontology note:** `Issue` traverses `State` via events.
- **Agent/API angle:** agent picks up issues with label `agent-task` and emits `agent_run_*` on each state change.
- **Domain example:** project-tracking — onboarding checklist.
- **What this teaches:** evidence-bound workflows.
- **Where this applies in production:** every regulated change.

## Tool workflow

### Git/GitHub
- Branch `LRN-1-workspaces`, commit, PR.
- PR template references `LRN-1`.

### Plane
- Use board view; drag cards across states.

### NocoBase
- Capture webhook into `plane_issue_events` collection.

### VS Code
- "Run task: Validate Practice Structure".

### Obsidian
- One reflection file per issue id.

### Grafana
- Panel on `audit_event.category=issue_state_change`.

### Telemetry
- `audit_event` per transition with `correlation_id` = `LRN-<n>`.

### Coding agent
- Optional: let the agent move only Plane → next state, never back.

## Troubleshooting
- Webhook silent — check workspace webhook secret and CORS.

## References
- Plane Issues — https://docs.plane.so/core-concepts/issues/issues-overview — overview
