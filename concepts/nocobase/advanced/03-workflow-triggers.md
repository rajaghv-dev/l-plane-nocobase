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

# Custom Workflow Triggers

Framework: NocoBase
Level: Advanced

## One-line intuition
You can register your own trigger type so workflows react to plugin-defined events.

## Why this exists
Built-in triggers cover collections + schedule; real domains need bespoke trigger semantics.

## First-principles explanation
- Plugin registers `WorkflowTrigger` subclass
- Trigger listens to a domain event (DB row, file system, queue, webhook)
- Fires workflow with `$context` payload

## Micro-concepts
- trigger inputs / context
- idempotency
- backpressure on bursty events

## UI view
Trigger appears in workflow editor dropdown.

## API / automation view
- Plugin code is server-side; agent ships PR.

## Workflow view
Trigger → workflow nodes use `$context` from the trigger.

## Telemetry view
- `workflow_run_started` with `trigger=<name>`
- p95 latency from event to workflow start

## Critical thinking
- What if the event source emits faster than the workflow can consume?
- How do you backfill events on plugin upgrade?
- When does a trigger need its own queue?

## Systems thinking
Trigger is the *boundary* between the domain world and the workflow engine; design it carefully.

## Agent/API perspective
Agent registers trigger + tests + docs; never enables in prod without owner approval.

## Ontology perspective
- Entities: `WorkflowTrigger`, `Event`, `Queue`
- Invariants: every trigger documents idempotency guarantees

## Practice session
See `practice/nocobase/advanced/03-workflow-triggers.md`.

## Tool workflow
- NocoBase: plugin
- Plane: feature ticket
- Git/GitHub: TS package
- VS Code: tests
- Obsidian: trigger design note
- Grafana: trigger latency
- Telemetry: workflow + queue events
- Coding agent: author + test

## References
- NocoBase Workflow Plugin Dev — https://docs.nocobase.com/development — official
