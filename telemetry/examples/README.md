# Telemetry Examples

Tiny, hand-validated samples to inspect before wiring real pipelines.

## Files

- `sample-events.jsonl` — one full correlation chain for `LRN-101` across `stage`, `agent_run`, `workflow`, `validation`, `audit`.

## Validate against schemas

```bash
python3 - <<'PY'
import json, sys
from pathlib import Path
try:
    import jsonschema
except ImportError:
    print("install jsonschema: pip install jsonschema"); sys.exit(1)

schemas_dir = Path("reports/schemas")
schemas = {p.stem.replace(".schema",""): json.load(open(p)) for p in schemas_dir.glob("*.schema.json")}

mapping = {
    "stage_started": "stage-progress",
    "stage_completed": "stage-progress",
    "agent_run_started": "agent-runs",
    "agent_run_completed": "agent-runs",
    "workflow_step_executed": "workflow-events",
    "audit_event": "workflow-events",
    "validation_passed": "validation-report",
    "validation_failed": "validation-report",
}

with open("telemetry/examples/sample-events.jsonl") as f:
    for line in f:
        evt = json.loads(line)
        key = mapping.get(evt["event_type"])
        if not key:
            print("skip:", evt["event_type"]); continue
        jsonschema.validate(evt, schemas[key])
        print("ok:", evt["event_type"], evt["correlation_id"])
PY
```

## Replay

The same events can be `curl`-shipped to a NocoBase mock or Loki HTTP endpoint to seed dashboards.
