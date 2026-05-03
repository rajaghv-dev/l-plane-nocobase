# Tool Stack Operating Model

How the tools work together in this learning repo.

## Roles

| Tool | Role | Primary use |
|------|------|-------------|
| Git / GitHub | Artifact truth | All files, history, CI, issue tracking |
| Plane | Planning cockpit | Stages, cycles, issues, roadmap |
| NocoBase | Control plane | Structured workflow records, approvals, audit log |
| VS Code | Engineering cockpit | Editing, running scripts, terminal |
| Obsidian | Learning cockpit | Reflection, ontology, doubt tracking, Dataview |
| Grafana | Visibility cockpit | Telemetry dashboards, metrics |
| Coding agents | Staged workers | Implement stages under human control |

## Integration pattern

```text
Plane issue
  → coding agent task
  → Git patch (VS Code)
  → bash validate-stage.sh
  → NocoBase validation record
  → Grafana dashboard (telemetry)
  → Obsidian reflection (daily-learning template)
```

## Stage workflow

```text
1. Read CURRENT_STAGE.md
2. Open matching STAGE_PROMPTS/<stage>.md
3. Create Plane issue for the stage
4. Work in VS Code (WSL)
5. Validate with scripts/
6. Update .learning-session/
7. Commit and push → GitHub Actions CI
8. Write Obsidian reflection
9. Emit telemetry JSON signal
10. Stop — ask permission for next stage
```

## When to use each tool

**Use Plane when:**
- Planning which stage to work on
- Tracking open doubts as issues
- Mapping a learning roadmap

**Use NocoBase when:**
- Recording validation results as structured data
- Building approval or audit workflows
- Exposing learning state via API

**Use Obsidian when:**
- Reflecting on a practice session
- Mapping concept relationships
- Querying learning progress with Dataview

**Use Grafana when:**
- Visualizing telemetry events over time
- Checking stage completion rates
- Monitoring agent-run outcomes

**Use coding agents when:**
- Implementing a stage under explicit instructions
- Running validations automatically
- Generating scaffold content within stage scope

## Telemetry taxonomy (summary)

See `telemetry/event-taxonomy.md` for full list.

Key event types:
- `stage-started` / `stage-completed`
- `practice-completed` / `practice-failed`
- `doubt-raised` / `doubt-resolved`
- `agent-run-started` / `agent-run-completed`
- `validation-passed` / `validation-failed`
