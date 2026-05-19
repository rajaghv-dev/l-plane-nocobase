---
type: domain
domain: agent-operations
safe_domain: true
stage: 10
---

# Agent Operations Domain

How coding agents (Claude / OpenCode / Codex) are commissioned, run, audited, and repaired.

## Entities

- `AgentTask` — work envelope with goal + DoD
- `AgentRun` — one execution
- `Tool` — capability the agent may invoke
- `Permission` — what the agent is allowed to do
- `Approval` — human gate
- `Evidence` — commit, audit row, dashboard panel
- `Repair` — fix triggered by a failure

## Relationships

- `AgentTask` is executed by one or more `AgentRun`s
- `AgentRun` invokes `Tool`s within `Permission` bounds
- Risky `Tool`s require `Approval`
- `AgentRun` outputs `Evidence`
- Failures trigger `Repair`

## Events

- `agent_run_started`, `agent_run_completed`, `agent_run_failed`, `agent_run_repair_requested`
- `tool_call_started`, `tool_call_completed`, `tool_call_failed`
- `approval_*`
- `repair_event`

## Invariants

- An agent never approves its own work
- Every run has a `correlation_id`
- Every closure has linked evidence

## Failure modes

- Underspecified `AgentTask` → guessing
- Permission too wide → blast radius
- Missing evidence → unauditable run

## Mapping to tools

| Concern | Tool |
|---|---|
| Task envelope | Plane `kind/agent-task` issue |
| Run record | NocoBase `agent_runs` |
| Permissions | NocoBase roles |
| Approvals | NocoBase Workflow Approval |
| Evidence | Git + NocoBase + Loki |
| Dashboards | Grafana `agent-run-health` |

## Safe domain rules

- Read-only by default; expand only when scope dictates.
- Never let an agent escalate its own role.

## Cross-links

- [[../mcp-agent/tool-map]]
- [[../mcp-agent/permission-map]]
- [[../mcp-agent/approval-map]]
- [[../mcp-agent/audit-map]]
- [[../dataview/agent-safety-review]]
