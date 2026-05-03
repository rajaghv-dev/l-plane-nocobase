# prompts.md — Reusable Prompts

## Continue current stage

```text
Read STAGES.md, CURRENT_STAGE.md, .learning-session/current-stage.md, agent-handoff.md, and validation-log.md.
Work only on the current stage.
Run self-tests.
Update session memory.
Stop and ask permission.
```

## Repair current stage

```text
Read validation-log.md and TODO.md.
Fix only failed or blocked current-stage items.
Run self-tests again.
Update session memory.
Stop.
```

## Plane lesson prompt

```text
Create a short Plane lesson for <TOPIC> at <LEVEL>.
Include first principles, micro-practice, validation, telemetry, Obsidian reflection, Grafana/report signal, ontology, agent/API perspective, references.
```

## NocoBase lesson prompt

```text
Create a short NocoBase lesson for <TOPIC> at <LEVEL>.
Include first principles, micro-practice, validation, telemetry, Obsidian reflection, Grafana/report signal, ontology, workflow/API/plugin angle, references.
```

## Practice prompt

```text
Create a micro-practice for <TOPIC> at <LEVEL>.
Every step must include action/config/API/workflow step, expected result, validation, telemetry event/metric/log, ontology, agent/API angle, Obsidian reflection, Grafana/report fields, and references.
```

## NocoBase plugin lab prompt

```text
Create a NocoBase custom plugin lab with scaffold, collection/API endpoint, permission model, workflow hook, validation, telemetry, Obsidian reflection, Grafana/report idea, and agent/API mapping.
```

## Integration lab prompt

```text
Create a Plane + NocoBase integration lab with Plane issue model, NocoBase record model, Git artifact mapping, coding-agent run, validation report, telemetry event, Grafana panel, Obsidian reflection, failure/recovery workflow.
```
