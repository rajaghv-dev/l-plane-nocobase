# Scripts

Bash helpers used by validation, VS Code tasks, and CI.

| Script | What it does | Exit codes |
|---|---|---|
| `check-required-files.sh` | Ensures all required top-level files and directories exist | 0 ok / 1 missing |
| `validate-stage.sh` | Top-level validator; chains every other script | 0 ok / 1 fail |
| `validate-json-schemas.sh` | Parses every `reports/schemas/*.schema.json` | 0 ok / 1 invalid |
| `validate-practice-structure.sh` | Checks frontmatter on every `practice/**/*.md` | 0 ok / 1 missing required |
| `validate-templates.sh` | Verifies every template exists and has its References section | 0 ok / 1 missing |
| `validate-frontmatter.sh` | Checks frontmatter on `concepts/`, `examples/`, `ontology/` `*.md` | 0 ok / 1 missing |
| `run-example.sh` | Prints an example file by `<framework> <name>` | 0 ok / 1 not found |

## Usage

```bash
# Single quick check
bash scripts/check-required-files.sh

# Full stage validation (chain)
bash scripts/validate-stage.sh

# Run a specific example
bash scripts/run-example.sh plane workspace-bootstrap
```

## VS Code tasks

The same commands are exposed in `.vscode/tasks.json` so they show under `Terminal → Run Task`.

## Adding a new validator

1. Add the script under `scripts/`.
2. Make it executable: `chmod +x scripts/your-script.sh`.
3. Append it to `validate-stage.sh`.
4. Add a row in the table above.
5. Update `.vscode/tasks.json` if it should be runnable from the editor.
