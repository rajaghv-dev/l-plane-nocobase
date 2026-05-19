# Stage Report — Stage <N> — <Name>

- **Stage:** <N>
- **Status:** completed with validation | partially completed; validation blocked because <reason> | incomplete; requires repair
- **Date:** YYYY-MM-DD
- **Agent / actor:** <name>

## What was done
- bullet 1
- bullet 2

## Validations run
- `bash scripts/check-required-files.sh` — ok / fail
- `bash scripts/validate-stage.sh` — ok / fail
- `bash scripts/validate-practice-structure.sh` — ok / fail
- `bash scripts/validate-json-schemas.sh` — ok / fail

## Files created or updated
- path 1
- path 2

## Telemetry signals emitted
- `stage_started` — correlation_id …
- `stage_completed` — correlation_id …

## Open doubts / blockers
- short title — file link

## Session memory updates
- `.learning-session/current-stage.md`
- `.learning-session/stage-history.md`
- `.learning-session/validation-log.md`
- `.learning-session/agent-handoff.md`
- `.learning-session/next-actions.md`
- `TODO.md`

## Git status
- branch, commits, push status

## Next stage
- Stage <N+1> — <Name> — requires permission
