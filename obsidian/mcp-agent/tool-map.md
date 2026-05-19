---
type: agent-map
stage: 10
domain: agent-operations
---

# Tool Map

What tools each agent role may invoke, and where each call is audited.

## Tool inventory

| Tool | Surface | Effect | Risk |
|---|---|---|---|
| `read_file` | local FS | read-only | low |
| `edit_file` | local FS | write | medium |
| `bash` | local shell | arbitrary | high |
| `git_commit` | Git | append commit | medium |
| `git_push` | Git remote | publish | high |
| `plane_create_issue` | Plane API | append | medium |
| `plane_update_issue` | Plane API | mutate | medium |
| `nocobase_create_row` | NocoBase API | append | medium |
| `nocobase_update_row` | NocoBase API | mutate | medium |
| `nocobase_delete_row` | NocoBase API | destructive | high |
| `http_get` | outbound | read | low |
| `http_post` | outbound | write | medium |
| `agent_subtask` | agent | recursive | high |

## Roles → allowed tools

| Role | Allowed tools |
|---|---|
| `agent-task-reader` | `read_file`, `http_get`, `plane_*` (read), `nocobase_*` (view) |
| `agent-task-writer` | reader + `edit_file`, `git_commit`, `plane_update_issue`, `nocobase_create_row`, `nocobase_update_row` |
| `agent-task-publisher` | writer + `git_push` (with approval) |
| `agent-task-destroyer` | writer + `nocobase_delete_row` (with approval) — used rarely |

## Audit

Every tool call emits:
- `tool_call_started`
- `tool_call_completed` or `_failed`

with `correlation_id`, `actor`, `attributes={tool, target, result}`.

## Cross-links

- [[permission-map]]
- [[approval-map]]
- [[audit-map]]
- [[../domains/agent-operations]]
