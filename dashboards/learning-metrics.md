# Learning Metrics

Learner-facing metrics shown on the Obsidian and Grafana dashboards.

## Stage metrics

| Metric | Definition | Source |
|---|---|---|
| `stage_completion_pct` | completed stages / total stages | `stage-history.md` |
| `stage_in_progress` | current stage id | `current-stage.md` |
| `stage_duration_days` | wall-clock days per stage | `stage-history.md` |
| `stage_validation_pass_rate` | passing validations / total runs | `validation-log.md` |

## Practice metrics

| Metric | Definition | Source |
|---|---|---|
| `practices_total` | count of practice files | `practice/**/*.md` |
| `practices_validated` | frontmatter `validated: true` | practice frontmatter |
| `practices_with_telemetry` | practice mentions telemetry event | grep |
| `practices_with_agent_angle` | practice mentions agent/API | grep |

## Doubt metrics

| Metric | Definition | Source |
|---|---|---|
| `doubts_open` | open doubts | Obsidian doubts |
| `doubts_resolved_7d` | resolved last 7 days | Obsidian doubts |
| `doubts_to_plane_ratio` | open doubts → Plane issues | cross-link |

## Agent metrics

| Metric | Definition | Source |
|---|---|---|
| `agent_runs_total` | runs in window | NocoBase `agent_runs` |
| `agent_run_failure_rate` | failed / total | NocoBase |
| `agent_repair_count` | repair events | telemetry |

## Domain coverage metrics

| Metric | Definition | Source |
|---|---|---|
| `domains_covered` | distinct domain values across examples | examples frontmatter |
| `safe_domain_examples` | examples flagged `safe_domain: true` | frontmatter |

## Visualization style

- Stage progress → stat panel + bar chart.
- Validation pass rate → gauge.
- Doubts open → stat (red if > threshold).
- Agent runs → time-series.
- Domain coverage → bar chart.
- Practices validated → percent gauge.
