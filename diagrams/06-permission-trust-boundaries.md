---
type: diagram
framework: integration
level: advanced
stage: 14
---

# Permission & Trust Boundaries

Where authentication and authorization land across the stack.

```mermaid
flowchart TB
  subgraph User Plane[Human Plane]
    U[User Browser]
  end
  subgraph Agent Plane[Agent Plane]
    AG[Coding Agent]
  end
  subgraph Tools[Tools]
    P[Plane]
    N[NocoBase]
    G[Git/GitHub]
    GR[Grafana]
    OB[Obsidian Vault]
  end

  U -->|"SSO / session"| P
  U -->|"SSO / session"| N
  U -->|"PAT"| G
  U -->|"viewer role"| GR
  U -->|"local"| OB

  AG -->|"agent token (scoped)"| P
  AG -->|"agent role (scoped)"| N
  AG -->|"PR + branch protection"| G
  AG -.->|"read-only summary"| GR
  AG -.->|"file API"| OB

  classDef tb fill:#fee2e2,stroke:#f87171
  class P,N,G,GR tb
```

## Trust boundary checklist

- Tokens never shared between humans and agents
- Every agent token has an expiry
- Every privileged action emits `audit_event`
- Approvals required for risky tools (see [[../obsidian/mcp-agent/approval-map]])

## Related

- [[../obsidian/mcp-agent/permission-map]]
- [[../obsidian/mcp-agent/approval-map]]
- [[../ontology/integration/00-integration-core]]
