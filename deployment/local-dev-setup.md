# Local Dev Setup

Set up the full tool stack locally before starting lessons.

## Prerequisites

| Tool | Install | Check |
|------|---------|-------|
| Git | https://git-scm.com | `git --version` |
| Docker Desktop | https://www.docker.com/products/docker-desktop | `docker info` |
| VS Code | https://code.visualstudio.com | `code --version` |
| Node.js 18+ | https://nodejs.org | `node --version` |
| Python 3.10+ | https://python.org | `python3 --version` |
| GitHub CLI | https://cli.github.com | `gh --version` |
| Obsidian | https://obsidian.md | open app |

## Plane (self-hosted via Docker)

```bash
# Clone Plane
git clone https://github.com/makeplane/plane.git
cd plane

# Copy env and start
cp .env.example .env
docker compose up -d

# Access at http://localhost
```

Default credentials: set up on first launch.

Reference: https://docs.plane.so/self-hosting/docker-compose

## NocoBase (self-hosted via Docker)

```bash
mkdir nocobase && cd nocobase

# Create docker-compose.yml — see NocoBase docs
docker compose up -d

# Access at http://localhost:13000
```

Default credentials: admin@nocobase.com / admin123

Reference: https://docs.nocobase.com/welcome/getting-started/installation/docker-compose

## Grafana (optional — for telemetry visualization)

```bash
docker run -d \
  -p 3000:3000 \
  --name grafana \
  grafana/grafana-oss

# Access at http://localhost:3000 (admin/admin)
```

## VS Code setup

Open the repo folder and install recommended extensions when prompted:

```bash
code /mnt/d/wsl/l-plane-nocobase/plane_nocobase_learning_prompt_kit
```

## Obsidian setup

See `obsidian/vault-setup-windows-wsl.md`.

## Verify

Run the check script to confirm repo structure is intact:

```bash
bash scripts/check-required-files.sh
bash scripts/validate-stage.sh
```
