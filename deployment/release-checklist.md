# Release Checklist

Use before pushing a completed stage to GitHub.

## Stage completion

- [ ] All stage deliverables created (see `STAGE_PROMPTS/<stage>.md`)
- [ ] No TODO stubs left in new files
- [ ] No content from future stages included

## Validation

- [ ] `bash scripts/check-required-files.sh` — passes
- [ ] `bash scripts/validate-stage.sh` — passes
- [ ] `bash scripts/validate-practice-structure.sh` — passes (if practices added)
- [ ] `bash scripts/validate-json-schemas.sh` — passes (if schemas added)

## Session memory

- [ ] `.learning-session/current-stage.md` — status set to `completed`
- [ ] `.learning-session/stage-history.md` — entry added
- [ ] `.learning-session/agent-handoff.md` — updated
- [ ] `.learning-session/validation-log.md` — updated
- [ ] `.learning-session/next-actions.md` — next stage noted

## Git

- [ ] Commit message starts with `Stage N:`
- [ ] PR opened with PR template filled in
- [ ] CI passes (GitHub Actions)

## Stop

- [ ] Stopped — waiting for permission before Stage N+1
