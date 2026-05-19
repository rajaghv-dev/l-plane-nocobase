---
type: diagram
framework: nocobase
level: intermediate
stage: 14
---

# NocoBase Core Diagram

```mermaid
classDiagram
  class Application
  class Plugin
  class Collection
  class Field
  class Relation
  class Page
  class Block
  class Role
  class Permission
  class Workflow
  class Run
  class Approval
  class AuditEvent

  Application "1" --> "*" Plugin
  Application "1" --> "*" Collection
  Collection "1" --> "*" Field
  Collection "1" --> "*" Relation
  Page "1" --> "*" Block
  Block "*" --> "1" Collection
  Role "1" --> "*" Permission
  Permission "*" --> "1" Collection
  Workflow "1" --> "*" Run
  Run "1" --> "*" Approval
  Run "*" --> "*" AuditEvent
```

## Related

- [[../ontology/nocobase/01-nocobase-core]]
- [[../concepts/nocobase/beginner/01-collections]]
