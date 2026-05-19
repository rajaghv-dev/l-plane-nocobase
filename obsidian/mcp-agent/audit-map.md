---
type: agent-map
stage: 10
domain: agent-operations
---

# Audit Map

Where audit lives and how to query it.

## Stores

- **NocoBase `audit_events`** — append-only collection (canonical)
- **Loki** — JSON log archive (mirror)
- **Tempo** — distributed trace history
- **Git history** — code/config changes
- **Plane comment threads** — planning narrative

## What lives where

| Signal | NocoBase | Loki | Tempo | Git | Plane |
|---|---|---|---|---|---|
| schema changes | yes | yes |  |  |  |
| workflow runs | yes | yes | yes |  |  |
| approvals | yes | yes |  |  | yes |
| agent runs | yes | yes | yes |  | yes |
| validations | yes | yes |  |  |  |
| commits |  |  |  | yes | yes |
| reflections |  |  |  | yes | yes |

## Join key

`correlation_id` is mandatory on every audit row.

## Sample queries

NocoBase (SQL):
```sql
SELECT * FROM audit_events
WHERE correlation_id = 'LRN-123'
ORDER BY timestamp ASC;
```

Loki (LogQL):
```logql
{job="agent-run"} |= "LRN-123" | json
```

Tempo:
```
{ correlation_id = "LRN-123" }
```

## Retention

- NocoBase: keep 12 months hot, archive after.
- Loki: 30 days hot.
- Tempo: 14 days.

## Cross-links

- [[tool-map]]
- [[permission-map]]
- [[approval-map]]
- [[../../telemetry/event-taxonomy]]
