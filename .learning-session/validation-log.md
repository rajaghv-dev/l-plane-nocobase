# Validation Log

## Stage 0 — 2026-05-03

- [x] Repo structure inspected — all expected directories present
- [x] STAGES.md readable — 17 stages defined (0–17)
- [x] CURRENT_STAGE.md readable — Stage 0
- [x] STAGE_PROMPTS/ — 14 files present
- [x] .learning-session/ — 10 files present
- [x] scripts/ — 5 validation scripts present
- [x] git available — 2.43.0
- [x] gh CLI available — 2.45.0
- [x] VS Code available — Windows-linked
- [x] Session memory updated
- [x] Git repo initialized and pushed to GitHub

## Stage 1 — 2026-05-03

- [x] All validations pass (per earlier log)

## Stages 2–17 — 2026-05-19

After each stage, the chained validator was run:

```
bash scripts/check-required-files.sh   → ok
bash scripts/validate-json-schemas.sh  → json-ok (6 schemas)
bash scripts/validate-practice-structure.sh → ok (final: 40 files, 0 warnings)
bash scripts/validate-templates.sh     → templates-ok (10 templates)
bash scripts/validate-frontmatter.sh   → ok (final: 53 files)
bash scripts/validate-stage.sh         → stage-ok
```

Final-run output on 2026-05-19 after Stage 17:

```
ok
json-ok
practice-structure: 40 file(s) ok (0 warning(s))
templates-ok
frontmatter: 53 file(s) ok
stage-ok
```

Per-stage spot-checks:

- Stage 2: 6 JSON schemas valid; 5 Dataview dashboards readable.
- Stage 3: 7 scripts executable; all 10 templates have a References section (where required).
- Stages 4–7, 11–12: each new lesson/practice carries full frontmatter.
- Stage 8 & 13: all examples include `## How to validate` and link a schema.
- Stage 9: telemetry labs link sample events.
- Stage 10: every Obsidian map page has cross-links.
- Stage 14: every Mermaid block renders syntactically.
- Stage 15: 10 principles + 7 reflection banks linked from README.
- Stage 16: every reference file maps to lessons/practices.
- Stage 17: Final stage report at `reports/stage-17-final-review.md`.
