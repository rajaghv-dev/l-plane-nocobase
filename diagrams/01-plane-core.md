---
type: diagram
framework: plane
level: intermediate
stage: 14
---

# Plane Core Diagram

Plane entities and their relationships.

```mermaid
classDiagram
  class Workspace {
    +slug
    +members
  }
  class Project {
    +identifier
    +states
    +labels
  }
  class Issue {
    +id
    +state
    +priority
  }
  class Cycle {
    +start_date
    +end_date
  }
  class Module {
    +name
    +status
  }
  class View {
    +filter
    +layout
  }
  class Label {
    +axis
    +value
  }

  Workspace "1" --> "*" Project
  Project "1" --> "*" Issue
  Project "1" --> "*" Cycle
  Project "1" --> "*" Module
  Project "1" --> "*" View
  Issue "*" --> "0..1" Cycle
  Issue "*" --> "*" Module
  Issue "*" --> "*" Label
```

## Related

- [[../ontology/plane/01-plane-core]]
- [[../concepts/plane/beginner/01-workspaces]]
