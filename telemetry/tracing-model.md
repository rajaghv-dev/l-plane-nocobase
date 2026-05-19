# Tracing Model

Distributed tracing for the Plane → Agent → Git → NocoBase → Obsidian loop.

## Trace boundary

A trace starts at a **planning event** (Plane issue created, doubt opened, stage started) and propagates `correlation_id` through every downstream span.

## Span taxonomy

| Span name | Parent | Notes |
|---|---|---|
| `learning.stage` | (root) | The stage as a whole |
| `agent.run` | `learning.stage` | One coding-agent invocation |
| `agent.tool_call` | `agent.run` | One tool/file/edit step |
| `git.commit` | `agent.run` | Git operation |
| `validation.script` | `agent.run` or `learning.stage` | Single validation run |
| `workflow.run` | `learning.stage` | NocoBase workflow execution |
| `workflow.step` | `workflow.run` | One step inside the workflow |
| `approval.cycle` | `workflow.run` | Request → grant/deny |
| `api.call` | any | Outbound HTTP/API call |
| `obsidian.reflection` | `learning.stage` | Reflection write |

## Attributes (recommended)

- `correlation_id` — trace key
- `framework` — plane | nocobase | integration
- `stage` — 0..17
- `actor` — user | agent:<model> | system
- `domain` — safe domain tag
- `result` — success | failure
- `failure_reason` — short enum

## Propagation

- HTTP — `traceparent` header (W3C) + custom `x-correlation-id`.
- CLI scripts — read/write `CORRELATION_ID` env var.
- NocoBase workflow — store `correlation_id` on each record.
- Plane → agent — embed `correlation_id` in the issue description / agent prompt.

## Sampling

- 100 % for `learning.stage`, `validation.script`, `approval.cycle`, `workflow.run`.
- Tail-based sampling for `agent.tool_call` and `api.call` (keep failures, sample successes).

## Tools

- OpenTelemetry SDK (preferred).
- Tempo / Jaeger backend.
- Grafana traces panel joined with Loki via `correlation_id`.

## Anti-patterns

- New `correlation_id` per span — destroys the join.
- Putting LLM prompt content in span attributes — keep hashes / lengths.
- Trace data leaking secrets — redact `attributes` the same way as logs.
