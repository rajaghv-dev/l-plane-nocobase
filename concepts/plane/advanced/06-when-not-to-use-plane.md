---
type: lesson
framework: plane
level: advanced
stage: 11
domain: project-tracking
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# When NOT to Use Plane

Framework: Plane
Level: Advanced

## One-line intuition
Plane fits planning, sequencing, and tracking. It does not fit document collaboration, ticketing-at-scale customer support, or business-state-of-record.

## Why this exists
Every tool wants to be everything. Boundaries protect simplicity.

## First-principles explanation
- Plane = *plan*; not master record
- Plane = *humans*; not high-volume events
- Plane = *project*; not customer pipeline

## Where Plane is the wrong tool

| Job | Better tool |
|---|---|
| Customer support tickets | dedicated helpdesk (Zendesk, etc.) |
| Long-form docs / RFCs | Obsidian, Notion, Confluence |
| High-throughput event store | Kafka + a DB |
| Business state of record | NocoBase (or RDBMS) |
| Real-time chat | Slack / Teams |
| Source of truth for code | Git |
| Approval-gated business operations | NocoBase Workflow + Approval |

## Telemetry view
- If Plane is leaking into wrong jobs, you'll see runaway label counts and stale issues.

## Critical thinking
- When does the urge to "do everything in Plane" reveal a deeper architectural gap?
- Where would a NocoBase collection beat a Plane label?
- What does it look like when Plane is *too* central?

## Systems thinking
Plane plays one role in a multi-tool cockpit; resist scope creep.

## Agent/API perspective
Agents respect tool boundaries; they push work to the right tool.

## Ontology perspective
Plane is the `Plan` face; everything else belongs elsewhere.

## Practice session
See `practice/plane/advanced/06-when-not-to-use-plane.md`.

## Tool workflow
- All tools: clarify boundaries

## References
- The Tool-Stack Operating Model — `docs/tool-stack-operating-model.md`
