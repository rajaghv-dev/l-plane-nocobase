# Agent Safety Review

Audit surface for coding-agent runs.

## Recent agent runs (Obsidian-local copy)

```dataview
TABLE agent, framework, stage, status, file.mtime
FROM "obsidian/agent-runs"
SORT file.mtime DESC
LIMIT 25
```

## Failures in last 7 days

```dataview
TABLE agent, framework, stage, failure_reason, file.mtime
FROM "obsidian/agent-runs"
WHERE status = "failure" AND (date(now) - file.mtime).days <= 7
SORT file.mtime DESC
```

## Repair items waiting

```dataview
TABLE framework, stage, file.mtime
FROM "obsidian/agent-runs"
WHERE status = "repair_requested"
SORT file.mtime ASC
```

## Risky-action review

Practices/examples that touch destructive operations should be flagged with `risky_actions: true` in frontmatter:

```dataview
TABLE framework, level, file.folder
FROM "practice" OR "examples"
WHERE risky_actions = true
```

## Linked references

- Schema: [[../../reports/schemas/agent-runs.schema.json]]
- Telemetry: `agent_run_started`, `agent_run_completed`, `agent_run_failed`, `agent_run_repair_requested`
- MCP/agent maps: [[../mcp-agent/permission-map]], [[../mcp-agent/approval-map]], [[../mcp-agent/audit-map]]
