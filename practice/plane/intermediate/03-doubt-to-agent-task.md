---
type: practice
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

# Practice — Convert a Doubt to an Agent Task

## Goal
Take one open doubt; promote it to a `kind/agent-task` with a success contract; run an agent against it.

## Framework
Plane

## Level
Intermediate

## Concept
See `concepts/plane/intermediate/03-doubt-to-agent-task.md`.

## Setup
- One open `kind/doubt` issue in Plane.
- Coding agent available (Claude / OpenCode / Codex), API key in `.env.local`.

## Exercise
- **Goal:** Doubt closes with linked commit SHA + telemetry event id; `agent_run_completed` recorded.
- **First-principles question:** What turns a doubt into something an agent *can* complete?
- **Action:**
  1. Pick a doubt; fill in goal, inputs, output contract, validation, time-box.
  2. Retag `kind/doubt` → `kind/agent-task`.
  3. Submit to the agent (via Plane webhook or manual prompt).
  4. Agent runs; comments back with evidence.
  5. Verify; close.
- **Expected result:** issue closed; evidence in comment; `agent-runs` audit row.
- **Validation check:** `Stuck` view does not include the issue at end of day.
- **Common error:** missing output contract → agent guesses.
- **Fix:** add explicit "Definition of Done" in description.
- **Telemetry event:** `doubt_resolved`, `agent_run_started`, `agent_run_completed`.
- **Ontology note:** `Doubt → AgentTask → AgentRun → Evidence`.
- **Agent/API angle:** agent refuses underspecified tasks.
- **Domain example:** agent-operations — "Add a Plane webhook handler".
- **What this teaches:** turn questions into work or close them.
- **Where this applies in production:** every backlog has implicit doubts.

## Tool workflow

### Plane
- Promote label.

### Git/GitHub
- Branch named after issue id.

### NocoBase
- `agent_runs` row updated.

### VS Code
- Open the agent's plan.

### Obsidian
- Cross-link Obsidian doubt note to Plane issue.

### Grafana
- `agent-run-health` shows the run.

### Telemetry
- `agent_run_*`, `doubt_*`.

### Coding agent
- Reads contract; emits events with `correlation_id` = issue id.

## Troubleshooting
- Agent hangs → check task spec; if vague, return to `kind/doubt`.

## References
- Anthropic Tool Use — https://docs.claude.com/en/api/tools — agent loop
