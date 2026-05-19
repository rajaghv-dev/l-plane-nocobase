# Open Doubts

## All open

```dataview
TABLE framework, stage, file.mtime AS "Last touched"
FROM "obsidian/doubts"
WHERE status = "open"
SORT file.mtime DESC
```

## Open by framework

```dataview
TABLE count(rows) AS "Open"
FROM "obsidian/doubts"
WHERE status = "open"
GROUP BY framework
SORT framework ASC
```

## Aging (> 14 days)

```dataview
TABLE framework, stage, file.mtime
FROM "obsidian/doubts"
WHERE status = "open" AND (date(now) - file.mtime).days > 14
SORT file.mtime ASC
```

## Resolution rate (last 30 days)

```dataview
TABLE
  filter(rows, (r) => r.status = "resolved").length AS "Resolved",
  filter(rows, (r) => r.status = "open").length AS "Open"
FROM "obsidian/doubts"
WHERE (date(now) - file.mtime).days <= 30
```

## Backing data

- Schema: [[../../reports/schemas/learning-doubts.schema.json]]
- Template: [[../templates/doubt-to-lesson]]
- Telemetry events: `doubt_opened`, `doubt_resolved`
