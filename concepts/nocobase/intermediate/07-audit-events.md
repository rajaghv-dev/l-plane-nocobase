---
type: lesson
framework: nocobase
level: intermediate
stage: 7
domain: compliance
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Audit Events Collection

Framework: NocoBase
Level: Intermediate

## One-line intuition
A single `audit_events` collection captures any meaningful state change with `category`, `correlation_id`, `actor`, and `payload`.

## Why this exists
Without an audit trail, governance is wishful thinking.

## First-principles explanation
- Append-only collection
- Fields: `event_type`, `category`, `actor`, `correlation_id`, `payload (JSON)`, `framework`, `stage`, `timestamp`
- Indexed on `correlation_id`, `category`, `timestamp`

## Micro-concepts
- append-only — never delete or edit rows
- backfill is a *new* row with `category=backfill`
- retention rules

## UI view
Page `Audit` with filters by category.

## API / automation view
- `audit_events:create` on every workflow step, approval, role change
- Conform to `reports/schemas/workflow-events.schema.json`

## Workflow view
Every workflow emits at least one audit row.

## Telemetry view
- `audit_event` event in logs/metrics
- panel `workflow-audit`

## Critical thinking
- When does append-only hurt? (Storage, GDPR right-to-be-forgotten.)
- How do you handle PII in `payload`?
- Should you store deleted records in audit? (Yes, hashed.)

## Systems thinking
Audit is the *long memory* of the system. Plane = short term, Audit = long term.

## Agent/API perspective
Agent emits audit rows for its own state transitions (`started`, `completed`, `failed`).

## Ontology perspective
- Entity: `AuditEvent`
- Invariants: rows are append-only; every row carries `correlation_id`.

## Practice session
See `practice/nocobase/intermediate/07-audit-events.md`.

## Tool workflow
- NocoBase: `audit_events` collection
- Plane: audit issue (governance)
- Git/GitHub: audit export
- VS Code: query snippets
- Obsidian: audit-map note
- Grafana: `workflow-audit`
- Telemetry: `audit_event`
- Coding agent: always emits

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — overview
