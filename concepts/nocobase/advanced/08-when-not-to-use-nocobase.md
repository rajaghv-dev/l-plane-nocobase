---
type: lesson
framework: nocobase
level: advanced
stage: 12
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# When NOT to Use NocoBase

Framework: NocoBase
Level: Advanced

## One-line intuition
NocoBase fits internal business state + workflows + audit. It does not fit high-volume events, low-latency real-time, or hardened public-facing apps.

## Why this exists
Every low-code tool has limits. Knowing them saves an incident.

## First-principles explanation
- Designed for moderate row counts (millions, not billions)
- Designed for human + agent throughput, not real-time streaming
- ACL is solid; not a substitute for a hardened auth provider for public users

## Where NocoBase is the wrong tool

| Job | Better tool |
|---|---|
| High-volume telemetry | TS DB / Kafka / ClickHouse |
| Public B2C app | hardened framework + IdP |
| Realtime collaboration | CRDT / Yjs / Liveblocks |
| ML feature store | dedicated tool |
| Source of truth for code | Git |
| Project planning UI | Plane |
| Documentation knowledge base | Obsidian / Notion |

## Telemetry view
- High-cardinality queries → slow queries panel
- Approaching row count limits → DB size + plan-stats panel

## Critical thinking
- When do you graduate part of your state out of NocoBase?
- What's the cost of staying *one* second too long?
- How do you split a NocoBase app?

## Systems thinking
NocoBase is the *control plane*, not the world.

## Agent/API perspective
Agents respect boundaries; they propose splits with evidence.

## Ontology perspective
- Entities: `Boundary`, `Migration`, `SplitProposal`
- Invariants: every split has a reversibility plan

## Practice session
See `practice/nocobase/advanced/08-when-not-to-use-nocobase.md`.

## Tool workflow
- All tools: clarify boundaries

## References
- The Tool-Stack Operating Model — `docs/tool-stack-operating-model.md`
