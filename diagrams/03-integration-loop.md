---
type: diagram
framework: integration
level: intermediate
stage: 14
---

# Integration Loop

The Plane → Agent → Git → NocoBase → Grafana → Obsidian loop.

```mermaid
flowchart LR
  P[Plane Issue]
  A[Coding Agent]
  G[Git Commit + PR]
  V[Validation Run]
  N[NocoBase Audit + agent_runs]
  R[Grafana Dashboards]
  O[Obsidian Reflection]

  P -->|"agent-task label"| A
  A -->|"commit + push"| G
  G -->|"CI runs"| V
  V -->|"event"| N
  A -->|"start/end events"| N
  N -->|"metrics + logs"| R
  P -->|"close issue"| O
  O -->|"doubt -> next task"| P

  classDef plane fill:#dbeafe
  classDef noco  fill:#fef3c7
  classDef graf  fill:#d1fae5
  classDef obs   fill:#ede9fe
  class P plane
  class N noco
  class R graf
  class O obs
```

## Related

- [[../ontology/integration/00-integration-core]]
- [[../examples/integrations/02-git-validation-loop]]
