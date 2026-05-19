# Stage Progress

## Current stage

Open `.learning-session/current-stage.md` directly — it's the source of truth.

## Stage history table

```dataview
TABLE without id
  file.link AS "Stage entry",
  stage,
  status,
  started,
  completed
FROM "reports/stage-runs"
SORT stage ASC
```

## Per-framework progress

```dataview
TABLE
  count(rows) AS "Artifacts",
  filter(rows, (r) => r.validated = true).length AS "Validated"
FROM "concepts" OR "practice" OR "examples"
WHERE framework
GROUP BY framework
SORT framework ASC
```

## Stages with open blockers

```dataview
TABLE stage, reason, file.mtime AS "Updated"
FROM "obsidian/blockers"
WHERE status = "open"
SORT stage ASC
```

## Backing data

- Schema: [[../../reports/schemas/stage-progress.schema.json]]
- Telemetry: `stage_started`, `stage_completed`, `stage_blocked`
- Session file: `.learning-session/stage-history.md`
