---
type: example
framework: integration
level: intermediate
stage: 8
domain: office
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Plane Issue → NocoBase Record

## Domain story
An office team uses Plane for planning. When an issue is created in the project `LRN`, a matching `plane_issues` record must appear in NocoBase so analytics and audit can see it.

## Framework
Integration

## Level
Intermediate

## Concepts covered
- Plane webhooks
- NocoBase API
- correlation_id propagation
- audit event emission

## Files
- `examples/integrations/_assets/plane-issue-create.payload.json` — sample webhook payload
- `examples/integrations/_assets/plane-issue-to-noco.sh` — minimal Bash relay (curl-only)

## How to run
```bash
bash scripts/run-example.sh integrations 01-plane-issue-to-nocobase-record
# end-to-end:
PLANE_TOKEN=... NOCO_TOKEN=... bash examples/integrations/_assets/plane-issue-to-noco.sh
```

## How to validate
- POST a test webhook payload from `webhook.site` or `curl`.
- Confirm one row in `plane_issues` with matching `plane_issue_id`.
- Confirm `audit_events` has `category=plane_issue_synced`.

## Telemetry
- `audit_event` with `correlation_id = plane_issue_id`
- panel: `workflow-audit`
- schema: `reports/schemas/workflow-events.schema.json`

## Ontology map
- Entities: `PlaneIssue`, `NocoBaseRecord`, `AuditEvent`
- Relationships: 1:1 mirroring
- Invariants: `correlation_id` matches Plane issue id

## Agent/API angle
The agent role `agent-task-writer` writes the row; another role `agent-task-reader` queries it. Never share roles.

## Production-learning workflow
Plane issue created → webhook → NocoBase row → Grafana update → Obsidian reflection (if learning task).

## Tool workflow

### Git/GitHub
- Script committed; secrets in `.env.local`.

### Plane
- Webhook configured on `issue.created`.

### NocoBase
- `plane_issues` collection mirrors Plane issue fields.

### VS Code
- Run REST request to mock the webhook.

### Obsidian
- Capture flow as a sequence diagram.

### Grafana
- Panel `plane → noco` lag.

### Telemetry
- `audit_event` per sync.

### Coding agent
- Optional: agent triggers a downstream task.

## References
- Plane Webhooks — https://docs.plane.so/ — webhook docs section
- NocoBase API — https://docs.nocobase.com/handbook/data-source-main — reference
