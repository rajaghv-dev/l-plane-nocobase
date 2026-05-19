# Logging Model

Logs are structured JSON, one event per line.

## Record shape

```json
{
  "timestamp": "2026-05-19T14:23:11.123Z",
  "level": "info",
  "event_id": "01HX2QY...",
  "event_type": "agent_run_completed",
  "category": "agent_run",
  "correlation_id": "01HX2Q9...",
  "actor": "agent:claude-sonnet-4-6",
  "framework": "integration",
  "stage": 8,
  "domain": "office",
  "message": "Agent run finished",
  "attributes": {
    "duration_ms": 4221,
    "tokens_in": 1820,
    "tokens_out": 712,
    "result": "success"
  }
}
```

## Levels

`debug` | `info` | `warn` | `error` | `audit`

Use `audit` for events that must reach the audit dashboard regardless of log level filters.

## Required fields

`timestamp`, `level`, `event_type`, `category`, `correlation_id`, `actor`.

## Redaction

- Strip secrets (`api_key`, `token`, `password`, `*_secret`) before logging.
- Replace PII in domain examples with placeholders (`<employee_id>`).
- Tag with `safe_domain: true` when emitted from sample/safe-domain code.

## Sinks

| Sink | Use |
|---|---|
| stdout JSON | local dev (default) |
| File `logs/*.jsonl` | local replay + Obsidian Dataview |
| Loki | Grafana log search |
| NocoBase `audit_events` | persistent audit |

## Examples

```jsonl
{"timestamp":"2026-05-19T14:01:02Z","level":"info","event_type":"stage_started","category":"learning","correlation_id":"01HX2Q9...","actor":"user","stage":4}
{"timestamp":"2026-05-19T14:05:33Z","level":"info","event_type":"validation_passed","category":"validation","correlation_id":"01HX2Q9...","actor":"system","stage":4,"attributes":{"script":"validate-stage.sh"}}
{"timestamp":"2026-05-19T14:12:08Z","level":"warn","event_type":"validation_failed","category":"validation","correlation_id":"01HX2Q9...","actor":"system","stage":4,"attributes":{"script":"validate-practice-structure.sh","missing":["telemetry"]}}
```

## Anti-patterns

- Multi-line logs — break Loki ingestion.
- Mixed text + JSON — pick JSON for all event emissions.
- Logging full LLM prompts — keep a hash or excerpt, not the full content.
