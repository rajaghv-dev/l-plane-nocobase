# Ontology Dashboard

Cockpit for the entity/relationship/event maps. Use this when designing models or examples.

## Domains

- [[domains/office-team]]
- [[domains/compliance]]
- [[domains/agent-operations]]

## Map sets

### Plane ontology

```dataview
LIST FROM "ontology/plane"
```

### NocoBase ontology

```dataview
LIST FROM "ontology/nocobase"
```

### Integration ontology

```dataview
LIST FROM "ontology/integration"
```

- [[../ontology/integration/00-integration-core]] — core loop
- [[../ontology/integration/01-retention-and-dr]] — retention, archival, DR

## MCP / agent maps

- [[mcp-agent/tool-map]]
- [[mcp-agent/permission-map]]
- [[mcp-agent/approval-map]]
- [[mcp-agent/audit-map]]

## Patterns

- **Entity** = noun with identity (Project, Issue, Record, AgentRun).
- **Relationship** = how two entities point at each other (Issue has Cycle).
- **Event** = state transition (`approval_granted`).
- **Invariant** = always-true rule (every approval must have an approver).
- **Failure mode** = how the invariant breaks.

## Cross-links

- [[dashboard]]
- [[dataview/domain-coverage]]
- [[../telemetry/event-taxonomy]]
