# Observability first

## Statement
Define telemetry shape **before** you code the feature. Emit events, then build the feature behind them.

## Why
Observability designed after-the-fact is bolted on; designed first, it is structural.

## Test
For any new endpoint or workflow, name the event_type and the dashboard panel before merging.

## Failure if violated
Silent regressions; debug-by-guess.

## See also
- [telemetry/event-taxonomy.md](../telemetry/event-taxonomy.md)
- [dashboards/telemetry-map.md](../dashboards/telemetry-map.md)
