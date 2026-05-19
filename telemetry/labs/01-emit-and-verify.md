---
type: practice
framework: integration
level: intermediate
stage: 9
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Lab — Emit and Verify One Event

## Goal
Emit one well-formed `agent_run_completed` event, validate it against the schema, and surface it in Grafana.

## Framework
Integration

## Level
Intermediate

## Concept
- `telemetry/event-taxonomy.md`
- `telemetry/logging-model.md`
- `reports/schemas/agent-runs.schema.json`

## Setup
- `examples/integrations/_assets/agent-run-emit.sh` available.
- Loki/Promtail or local JSON file.
- Python 3 with `jsonschema` (`pip install jsonschema`).

## Exercise
- **Goal:** Emit one event, validate, render.
- **First-principles question:** What three fields prove the event is *joinable* with other signals?
- **Action:**
  1. `CORRELATION_ID=$(uuidgen) bash examples/integrations/_assets/agent-run-emit.sh > /tmp/events.jsonl`
  2. Validate: `python3 -c "import json,jsonschema,sys; schema=json.load(open('reports/schemas/agent-runs.schema.json')); [jsonschema.validate(json.loads(l), schema) for l in open('/tmp/events.jsonl')]"`
  3. Tail into Loki (or just `grep` for now).
  4. Open `agent-run-health` dashboard; filter by `correlation_id`.
- **Expected result:** schema validation passes; dashboard panel updates.
- **Validation check:** event satisfies required fields + `correlation_id` present.
- **Common error:** missing required field.
- **Fix:** check schema.
- **Telemetry event:** `agent_run_completed`.
- **Ontology note:** event = record of state transition.
- **Agent/API angle:** emitter is the agent runtime; verifier is independent.
- **Domain example:** software-delivery — every change emits one.
- **What this teaches:** events are contracts, not freeform logs.
- **Where this applies in production:** every observable service.

## Tool workflow

### Telemetry
- jsonl emitter; jsonschema validator.

### Grafana
- Loki source pointed at the file.

### Plane
- Linked lab issue.

### NocoBase
- Optional — mirror into `agent_runs`.

### VS Code
- REST Client / Bash task.

### Obsidian
- Reflection note.

### Git/GitHub
- Commit the lab outputs example.

### Coding agent
- Emits real events.

## Troubleshooting
- jsonschema not installed → `pip install jsonschema`.

## References
- OpenTelemetry — https://opentelemetry.io/docs/ — reference
- Grafana Loki — https://grafana.com/docs/loki/latest/ — reference
