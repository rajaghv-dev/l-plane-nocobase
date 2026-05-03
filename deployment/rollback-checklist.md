# Rollback Checklist

Use if a stage is broken and needs to be reverted or repaired.

## Identify the problem

- [ ] Run `bash scripts/validate-stage.sh` — capture the error
- [ ] Open a Validation Failure GitHub issue (`.github/ISSUE_TEMPLATE/validation-failure.md`)
- [ ] Identify which commit introduced the problem: `git log --oneline`

## Repair options

### Option A — Fix forward

- [ ] Fix the failing file(s)
- [ ] Re-run validation
- [ ] Commit: `Stage N: fix <what>`

### Option B — Revert to last good commit

```bash
# Find the last good commit hash
git log --oneline

# Revert (creates a new commit, safe)
git revert <commit-hash>
```

- [ ] Confirm validation passes after revert
- [ ] Update `.learning-session/validation-log.md` with what happened

## After rollback

- [ ] Update `CURRENT_STAGE.md` if stage status changed
- [ ] Open an Agent Repair issue if agent caused the break
- [ ] Document root cause in `.learning-session/decisions.md`
