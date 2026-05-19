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

# Practice — Build Three Working Views

## Goal
Save three high-value views: "Stuck", "Mine", "Stage 4".

## Framework
Plane

## Level
Beginner

## Concept
See `concepts/plane/beginner/06-views.md`.

## Setup
- Project with enough issues to filter on.

## Exercise
- **Goal:** Three named views, pinned, with clear filter rules.
- **First-principles question:** What question does this view answer that the default board cannot?
- **Action:**
  1. **Stuck** — issues in `Practising` or `Validating` and updated > 3 days ago.
  2. **Mine** — assigned-to-me AND state ≠ Done.
  3. **Stage 4** — module = `stage-04` OR label = `stage-04`.
- **Expected result:** Pinned views appear in sidebar; reload reproduces them.
- **Validation check:** three view URLs bookmarked in VS Code.
- **Common error:** filter values out of date when labels are renamed.
- **Fix:** treat views as queries; review monthly.
- **Telemetry event:** `ui_decision` `{view: Stuck/Mine/Stage 4}`.
- **Ontology note:** `View` is a `Filter` over `Issue`.
- **Agent/API angle:** agents do not use views; they call the API.
- **Domain example:** project-tracking — daily stand-up dashboard.
- **What this teaches:** reusable queries.
- **Where this applies in production:** any team meeting with a backlog.

## Tool workflow

### Plane
- Views tab → Create.

### VS Code
- Bookmark all 3 URLs.

### Obsidian
- Daily-learning note links each view.

### Telemetry
- `ui_decision` when you pin/rename a view.

### Coding agent
- N/A.

## Troubleshooting
- "View shows nothing" — recheck label values; case-sensitive.

## References
- Plane Views — https://docs.plane.so/core-concepts/views/views-overview — overview
