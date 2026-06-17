# SKILL.md — Deploy Skill

This skill handles all deployment operations for the project.
Claude should read this file before performing any deployment-related tasks.

---

## 📋 Skill Overview

- **Name**: deploy
- **Purpose**: Automate and guide deployment to staging and production environments.
- **Environments**: `development`, `staging`, `production`
- **CI/CD**: GitHub Actions (see `.github/workflows/deploy.yml`)

---

## 🚀 Deployment Targets

| Environment | Trigger             | URL                         | Branch   |
|-------------|---------------------|-----------------------------|----------|
| Development | Local / manual      | http://localhost:3000       | any      |
| Staging     | Push to `develop`   | https://staging.example.com | develop  |
| Production  | Push to `main`      | https://example.com         | main     |

---

## 📋 Pre-Deploy Checklist

Before deploying, Claude must verify ALL of these:

```bash
# 1. All tests pass
pytest && npm test

# 2. Linting passes
ruff check . && npm run lint

# 3. No untracked secret files
git status

# 4. Migrations are ready
python manage.py migrate --check   # Django
alembic check                      # SQLAlchemy

# 5. Build succeeds
npm run build
```

---

## 🔄 Deployment Steps

### Staging Deployment

```bash
# 1. Ensure you're on the develop branch
git checkout develop && git pull origin develop

# 2. Run pre-deploy checks
bash .claude/skills/deploy/pre-deploy-check.sh

# 3. Deploy (triggers CI automatically via push, or manually:)
gh workflow run deploy.yml --ref develop -f environment=staging

# 4. Monitor deployment
gh run watch

# 5. Verify deployment
curl https://staging.example.com/api/v1/health
```

### Production Deployment

```bash
# 1. Create release PR: develop → main
gh pr create --base main --head develop --title "Release: $(date +%Y-%m-%d)"

# 2. After approval and merge, tag the release
git tag -a "v$(date +%Y.%m.%d)" -m "Production release"
git push origin --tags

# 3. Monitor rollout
gh run watch

# 4. Verify production
curl https://example.com/api/v1/health
```

---

## 🔙 Rollback Procedure

```bash
# Find the last good deployment
gh run list --workflow=deploy.yml

# Roll back to previous release
git revert HEAD --no-edit
git push origin main

# Or redeploy the previous tag
gh workflow run deploy.yml -f version=v2024.01.14
```

---

## 🚨 Emergency Procedures

- **Production is down**: Contact `on-call@example.com`, check `#incidents` Slack channel.
- **Database corruption**: DO NOT restart services. Escalate immediately.
- **Security breach**: Rotate all secrets immediately, then investigate.

See `deploy-config.md` for environment variable references.
