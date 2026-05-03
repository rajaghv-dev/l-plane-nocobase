# Security Review Checklist

Run before pushing to a shared or public repo.

## Secrets and credentials

- [ ] No API keys, tokens, or passwords in any file
- [ ] No `.env` files committed (check `.gitignore`)
- [ ] No database connection strings
- [ ] `git log --all --full-history -- "**/.env"` returns empty

## Sensitive data

- [ ] No real user data, PII, or PHI in example files
- [ ] No internal hostnames, IPs, or private URLs
- [ ] All example data is synthetic or clearly fictional

## Dependencies

- [ ] No shell scripts run untrusted remote code (`curl | bash` pattern)
- [ ] Docker images pin versions (no `:latest` in production use)
- [ ] No packages installed from untrusted sources

## Permissions

- [ ] Scripts are not world-writable: `find scripts/ -perm /o+w`
- [ ] No `chmod 777` in scripts

## GitHub Actions

- [ ] Workflows do not expose secrets in logs (`echo $SECRET` pattern)
- [ ] Third-party actions pinned to a commit hash or verified version

## Repo visibility

- [ ] If public: confirm no internal or proprietary content
- [ ] README describes the repo purpose clearly
