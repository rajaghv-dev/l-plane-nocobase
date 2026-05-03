# Obsidian Vault Setup — Windows + WSL

## Goal

Use this repo as an Obsidian vault on Windows while editing via WSL/VS Code.

## Setup steps

### 1. Install Obsidian on Windows

Download from https://obsidian.md — install the Windows app.

### 2. Open the repo as a vault

- Open Obsidian → "Open folder as vault"
- Navigate to: `D:\wsl\l-plane-nocobase\plane_nocobase_learning_prompt_kit`
- (The WSL path `/mnt/d/wsl/l-plane-nocobase/plane_nocobase_learning_prompt_kit` maps to the same folder on Windows)

### 3. Recommended Obsidian plugins

Install via Settings → Community plugins:

| Plugin | Purpose |
|--------|---------|
| Dataview | Query notes as a database |
| Templater | Use templates in `/obsidian/templates/` |
| Calendar | Daily note navigation |
| Git | Push/pull without leaving Obsidian |
| Tag Wrangler | Manage tags across notes |

### 4. Configure Templater

- Settings → Templater → Template folder: `obsidian/templates`

### 5. Configure Daily notes

- Settings → Daily notes → Template: `obsidian/templates/daily-learning`
- Folder: `reflections/`

### 6. Configure Dataview

- Settings → Dataview → Enable JavaScript queries: on
- Inline queries: on

### 7. Git plugin (optional)

- Settings → Git → Auto pull on startup: on
- Auto push: on commit

## Folder map

```text
obsidian/
  templates/         ← Templater templates
  dataview/          ← Dataview dashboard snippets
  domains/           ← Domain concept notes
  mcp-agent/         ← Agent/MCP maps
  dashboard.md       ← Main cockpit view
  ontology-dashboard.md
reflections/         ← Daily learning notes (auto-created by Calendar)
```

## Notes

- Edit `.md` files in VS Code (WSL); Obsidian picks up changes instantly.
- Do not store credentials or secrets in the vault.
- Obsidian config (`.obsidian/`) is gitignored by default — add it if you want to share settings.
