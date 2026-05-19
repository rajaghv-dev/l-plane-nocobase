---
type: diagram
framework: integration
level: intermediate
stage: 14
---

# Doubt → Evidence

```mermaid
sequenceDiagram
  actor L as Learner
  participant Ob as Obsidian
  participant P as Plane
  participant Ag as Agent
  participant Git as Git
  participant N as NocoBase

  L->>Ob: write doubt note
  Ob->>P: mirror as kind/doubt issue
  L->>P: refine into kind/agent-task
  P-->>Ag: pickup
  Ag->>Git: branch + commit
  Ag->>N: open agent_run row
  Ag->>P: comment with evidence
  Ag->>N: close agent_run row
  L->>P: verify + close
```

## Related

- [[../concepts/plane/intermediate/03-doubt-to-agent-task]]
- [[../obsidian/mcp-agent/tool-map]]
