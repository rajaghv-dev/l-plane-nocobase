# Examples

End-to-end illustrations across safe domains. Each example is one Markdown file with metadata + a "how to run" + "how to validate" block.

## Layout

- `plane/` — Plane-only examples
- `nocobase/` — NocoBase-only examples
- `integrations/` — multi-tool examples (Stage 8 + Stage 13)

## Safe domains (covered)

- `office` — internal operations
- `compliance` — audit + attestation
- `legal-safe` — contract intake routing (no advice)
- `finance-safe` — purchase requests (no advice)
- `medical-safe` — operational routing (no diagnosis/treatment)
- `pharma-safe` — supplier onboarding (no regulatory claims)
- `agent-operations` — coding-agent lifecycle
- `software-delivery` — CI / deployment / observability
- `project-tracking` — Plane planning

## Running

```bash
bash scripts/run-example.sh <framework> <name>
```

## Validating

Each example's `## How to validate` section gives explicit steps. Common signals:

- Plane issue moved to expected state
- NocoBase row present with expected `correlation_id`
- Grafana dashboard panel updates within 30s
- Audit row in `audit_events`
