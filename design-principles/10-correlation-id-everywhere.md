# correlation_id everywhere

## Statement
Every event, every API call, every log line carries `correlation_id`. Plane issue id is its default carrier.

## Why
The id is what lets four systems tell the same story.

## Test
For any production event, can you reassemble its path across Plane, Git, NocoBase, Grafana, Obsidian?

## Failure if violated
Unjoinable signals; mystery incidents.

## See also
- [telemetry/tracing-model.md](../telemetry/tracing-model.md)
- [telemetry/labs/02-correlation-id-join.md](../telemetry/labs/02-correlation-id-join.md)
