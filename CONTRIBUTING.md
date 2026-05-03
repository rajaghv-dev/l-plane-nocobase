# Contributing

This is a personal learning repo. Contributions follow the staged workflow.

## Rules

- Work one stage at a time. Read `CURRENT_STAGE.md` before starting.
- Do not add content from future stages.
- Run `bash scripts/validate-stage.sh` before committing.
- Update `.learning-session/` after each stage.
- Stop and ask permission before the next stage.

## Workflow

```text
1. Read CURRENT_STAGE.md and STAGE_PROMPTS/<stage>.md
2. Do the work for that stage only
3. Run validate-stage.sh
4. Update .learning-session/ files
5. Commit with a stage-prefixed message: "Stage N: ..."
6. Push and open PR using the PR template
7. Stop — ask permission to continue
```

## Commit message format

```text
Stage N: short description

Optional longer explanation.
```

## Tool stack roles

| Tool | Role |
|------|------|
| Git/GitHub | Artifact truth, history, CI |
| Plane | Stage planning, issues, cycles |
| NocoBase | Control plane, approvals, audit records |
| VS Code | Engineering cockpit |
| Obsidian | Learning and ontology cockpit |
| Grafana | Telemetry and visibility |
| Coding agents | Staged workers |
