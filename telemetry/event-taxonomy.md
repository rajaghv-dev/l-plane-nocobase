# Event Taxonomy

All events share these envelope fields:

```text
event_id        ULID                required
event_type      string              required (see categories below)
category        string              required
correlation_id  ULID/UUID           required
actor           string              required  (user | agent | system)
framework       string              optional  (plane | nocobase | integration)
stage           integer             optional
domain          string              optional  (office | compliance | ...)
timestamp       RFC3339             required
attributes      object              optional
```

## Learning

- `stage_started` — stage moved from `not-started` to `in-progress`.
- `stage_completed` — stage moved to `completed`.
- `stage_blocked` — stage cannot proceed; reason in `attributes.reason`.
- `doubt_opened` — new doubt logged in Obsidian/Plane.
- `doubt_resolved` — doubt closed.
- `reflection_written` — Obsidian reflection saved.
- `practice_validated` — practice file marked `validated: true`.

## Agent runs

- `agent_run_started`
- `agent_run_completed`
- `agent_run_failed`
- `agent_run_repair_requested`

## Validation

- `validation_passed`
- `validation_failed`
- `repair_event`

## Workflow (NocoBase)

- `workflow_step_executed`
- `workflow_run_completed`
- `workflow_run_failed`
- `ui_decision`

## Approval (NocoBase)

- `approval_requested`
- `approval_granted`
- `approval_denied`
- `approval_timed_out`

## Audit

- `audit_event` — generic audit envelope with `attributes.category`.

## API

- `api_call_started`
- `api_call_completed`
- `api_call_failed`

## Failure / repair

- `failure_event`
- `repair_event` — references the original failure via `attributes.failure_event_id`.

## Naming rule

`<noun>_<verb_past_tense>` — events describe completed facts, not commands.

## When to emit (cheat sheet)

| Boundary | Event |
|---|---|
| Plane issue → in progress | `stage_started` if mapped, else `agent_run_started` |
| Coding-agent invoke | `agent_run_started` |
| Coding-agent finish | `agent_run_completed` / `_failed` |
| Validation script run | `validation_passed` / `_failed` |
| NocoBase workflow step | `workflow_step_executed` |
| NocoBase approval pressed | `approval_*` |
| Plane issue closed | `stage_completed` if it ends a stage |

## Anti-patterns

- Free-text event names — keep the controlled list.
- Reusing `correlation_id` across unrelated work — start a new one at every planning boundary.
- Logging secrets in `attributes` — strip tokens before emit.
