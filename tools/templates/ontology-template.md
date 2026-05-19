---
type: ontology
framework: # plane | nocobase | integration
level: # beginner | intermediate | advanced
stage: # 0..17
domain: # office | compliance | ...
safe_domain: # true | false
validated: false
---

# Ontology — <title>

## Entities
- `Entity` — definition, identity, owner

## Relationships
- `A — relationship_name → B` — cardinality, ownership

## Events
- `event_name` — when, who, payload essentials

## Invariants
- Always-true rules (e.g., "every approval must have an approver")

## Failure modes
- How invariants break, and what the system should do

## Source-of-truth mapping
- Where each entity lives (Git, Plane, NocoBase, Obsidian)

## Cross-links
- Lesson(s): …
- Practice(s): …
- Diagram(s): …
- Telemetry schema: …
