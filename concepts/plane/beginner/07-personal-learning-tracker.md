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

# Personal Learning Tracker in Plane

Framework: Plane
Level: Beginner

## One-line intuition
Use one Plane project as your personal learning operating system — stages, doubts, practices, reflections.

## Why this exists
Learning without tracking decays. A tracker makes invisible work visible, ties it to evidence, and creates a feedback loop.

## First-principles explanation
- Project: `LRN — Plane + NocoBase Learning`
- States: `Backlog → Studying → Practising → Validating → Reflecting → Done → Repair`
- Modules: one per stage (`stage-04`, `stage-05`, …)
- Cycles: weekly or per-stage
- Issue types via labels: `lesson`, `practice`, `doubt`, `reflection`

## Micro-concepts
- doubt issue — open question
- repair issue — fix linked to a validation failure
- evidence link — commit SHA / file path / Obsidian note

## UI view
Project board with the seven-state workflow.

## API / automation view
- Webhook on state change → emit `stage_*` events
- Daily summary script reads "Studying" + "Practising" lists

## Workflow view
- Open daily-learning note → pick top 3 issues → move to Studying
- Reach "Practising" → run practice file → run validations
- Reach "Validating" → emit `validation_*`
- Reach "Reflecting" → write Obsidian reflection
- Close → emit `stage_completed` if final issue of a stage

## Telemetry view
- `stage_started`, `stage_completed` on cycle/module
- `doubt_opened` when a `doubt` label issue is created
- `validation_passed/failed` from scripts

## Critical thinking
- Why one project for many domains vs. one per domain?
- What does the "Repair" state buy you over "Reopened"?
- When is Obsidian a better tracker than Plane?

## Systems thinking
Plane = planning surface. Obsidian = reflection surface. NocoBase = audit. Git = evidence. They share `correlation_id` via the Plane issue id.

## Agent/API perspective
Agent runs only against issues with label `agent-task`. Always close with evidence (commit SHA + telemetry event id).

## Ontology perspective
- Entities: `LearningIssue`, `Doubt`, `Reflection`, `Repair`
- Events: `doubt_opened`, `doubt_resolved`, `repair_event`, `stage_*`
- Invariants: a Repair must link to a `validation_failed` event id

## Practice session
See `practice/plane/beginner/07-personal-learning-tracker.md`.

## Tool workflow
- Plane: project + states + labels + modules
- Git/GitHub: branches by Plane issue id
- NocoBase: mirrors doubts and repairs
- VS Code: tasks open the practice runner
- Obsidian: per-issue reflection
- Grafana: stage progress dashboard
- Telemetry: stage + doubt events
- Coding agent: agent-task label gate

## References
- Plane docs — https://docs.plane.so/ — overview
- Atomic Habits (chapter on tracking) — book — habit-formation principle
