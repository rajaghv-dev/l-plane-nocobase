---
type: diagram
framework: integration
level: intermediate
stage: 14
---

# Failure → Repair Cycle

```mermaid
stateDiagram-v2
  [*] --> Validating
  Validating --> Passed: validation_passed
  Validating --> Failed: validation_failed
  Failed --> RepairOpen: auto-create kind/repair
  RepairOpen --> RepairInProgress: assigned
  RepairInProgress --> Validating: fix pushed
  Passed --> [*]
```

## Related

- [[../examples/integrations/02-git-validation-loop]]
- [[../telemetry/labs/03-failure-and-repair]]
