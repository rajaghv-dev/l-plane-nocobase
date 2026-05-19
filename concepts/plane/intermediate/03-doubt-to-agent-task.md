---
type: lesson
framework: plane
level: intermediate
stage: 6
domain: agent-operations
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Doubt → Agent Task

Framework: Plane
Level: Intermediate

## One-line intuition
A doubt is a learner's open question; once well-formed, it becomes an `agent-task` that a coding agent can pick up.

## Why this exists
Open doubts are work without owners. Convert them into bounded tasks with success criteria.

## First-principles explanation
- Doubt is captured in Obsidian; mirrored as Plane issue with label `doubt`.
- When the doubt has a clear question + success criterion, retag to `agent-task` and add an `agent-task` description block.
- Agent picks `agent-task` issues, runs, attaches evidence, closes or returns to `doubt` if blocked.

## Micro-concepts
- well-formed task: goal, inputs, output contract, validation, time box
- evidence: commit SHA, telemetry event id, NocoBase audit row id

## UI view
Filter view "agent-tasks ready"; another for "agent-tasks blocked".

## API / automation view
- `PATCH /issues/<id>` to retag; webhook fires agent enqueue.
- Agent calls back with comment containing evidence.

## Workflow view
1. Doubt opened → Plane issue (label `doubt`).
2. Refine into task: success criterion in description.
3. Retag to `agent-task`.
4. Agent picks up → emits `agent_run_started`.
5. Agent finishes → emits `agent_run_completed` + evidence comment.
6. Human verifies → closes issue.

## Telemetry view
- `doubt_opened`, `doubt_resolved`
- `agent_run_*`

## Critical thinking
- When is a doubt *not yet* a task?
- When should you keep a doubt as a doubt (e.g., research that has no obvious done state)?
- How do you prevent agent task sprawl?

## Systems thinking
Doubt → task → run → evidence → closed. The pipeline is the loop.

## Agent/API perspective
Agent must refuse work without success criteria; that refusal is its safety net.

## Ontology perspective
- Entities: `Doubt`, `AgentTask`, `AgentRun`, `Evidence`
- Invariants: an `AgentTask` has a success criterion; a closed `AgentTask` has linked `Evidence`.

## Practice session
See `practice/plane/intermediate/03-doubt-to-agent-task.md`.

## Tool workflow
- Plane: label flow `doubt → agent-task`
- Git/GitHub: agent attaches commits
- NocoBase: `agent_runs` row created
- Obsidian: doubt note linked
- Grafana: agent run dashboard
- Telemetry: `doubt_*`, `agent_run_*`
- Coding agent: refuses underspecified tasks

## References
- Anthropic Claude tool use — https://docs.claude.com/en/api/tools — agent loop concept
