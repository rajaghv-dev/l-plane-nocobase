# Learning Dashboard

Top-level Obsidian dashboard. Open this first.

## Pinned panels

### Current stage

```dataviewjs
const f = dv.io.load("../.learning-session/current-stage.md");
dv.paragraph(await f);
```

### Open doubts

```dataview
TABLE framework, stage, status, file.mtime AS "Last touched"
FROM "obsidian/doubts"
WHERE status = "open"
SORT file.mtime DESC
LIMIT 20
```

### Unvalidated practices

```dataview
TABLE framework, level, file.folder AS "Where"
FROM "practice"
WHERE validated = false
SORT framework ASC
```

### Last 10 reflections

```dataview
TABLE framework, stage, file.mtime
FROM "obsidian/reflections" OR "reflections"
SORT file.mtime DESC
LIMIT 10
```

### Pending stage transitions

Read `.learning-session/next-actions.md`.

### Cross-links

- [[ontology-dashboard]]
- [[dataview/stage-progress]]
- [[dataview/domain-coverage]]
- [[dataview/open-doubts]]
- [[dataview/unvalidated-practices]]
- [[dataview/agent-safety-review]]

## Maintenance

- All practices and lessons should declare `framework`, `level`, `stage`, and `validated` in frontmatter.
- New doubts go under `obsidian/doubts/<yyyymmdd-slug>.md`.
- Reflections go under `obsidian/reflections/` and inherit the same frontmatter pattern.
