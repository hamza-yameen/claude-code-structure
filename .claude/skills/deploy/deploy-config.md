# Deploy Configuration Reference

Environment variables and configuration for each deployment environment.

---

## 🔑 Environment Variables

### Required for All Environments

| Variable             | Description                          | Example                          |
|----------------------|--------------------------------------|----------------------------------|
| `DATABASE_URL`       | PostgreSQL connection string         | `postgresql://user:pass@host/db` |
| `REDIS_URL`          | Redis connection string              | `redis://localhost:6379`         |
| `SECRET_KEY`         | App secret key (min 32 chars)        | Generated with `openssl rand -hex 32` |
| `ALLOWED_HOSTS`      | Comma-separated allowed hostnames    | `example.com,www.example.com`    |
| `LOG_LEVEL`          | Logging verbosity                    | `INFO`, `DEBUG`, `WARNING`       |

### Production Only

| Variable             | Description                          | Where Set                        |
|----------------------|--------------------------------------|----------------------------------|
| `SENTRY_DSN`         | Error tracking DSN                   | GitHub Secrets → `SENTRY_DSN`    |
| `STRIPE_SECRET_KEY`  | Payment processing key               | GitHub Secrets → `STRIPE_SECRET` |
| `AWS_ACCESS_KEY_ID`  | AWS credentials                      | GitHub Secrets → `AWS_ACCESS_KEY`|
| `AWS_SECRET_ACCESS_KEY` | AWS credentials                   | GitHub Secrets → `AWS_SECRET_KEY`|
| `S3_BUCKET`          | Static/media files bucket            | `my-app-production`              |

### Staging Only

| Variable             | Description                          | Default                          |
|----------------------|--------------------------------------|----------------------------------|
| `STRIPE_SECRET_KEY`  | Stripe test key                      | Starts with `sk_test_`           |
| `DEBUG`              | Enable debug mode                    | `false`                          |

---

## 🗄️ Database Configuration

```bash
# Production database (managed PostgreSQL on RDS/Cloud SQL)
DATABASE_URL=postgresql://app_user:${DB_PASSWORD}@prod-db.example.com:5432/app_prod

# Staging database
DATABASE_URL=postgresql://app_user:${DB_PASSWORD}@staging-db.example.com:5432/app_staging

# Connection pool settings
DB_POOL_SIZE=10
DB_MAX_OVERFLOW=20
DB_POOL_TIMEOUT=30
```

---

## 🐳 Docker / Container Config

```yaml
# docker-compose.yml reference
services:
  app:
    image: my-app:${VERSION:-latest}
    environment:
      - DATABASE_URL=${DATABASE_URL}
      - REDIS_URL=${REDIS_URL}
    ports:
      - "${PORT:-8000}:8000"
    depends_on:
      - db
      - redis
```

---

## ☁️ Cloud Provider Settings

### AWS (if applicable)
- **Region**: `us-east-1`
- **ECS Cluster**: `my-app-cluster`
- **Service**: `my-app-service`
- **Task Definition**: `my-app-task`

### GCP (if applicable)
- **Project**: `my-gcp-project`
- **Region**: `us-central1`
- **Cloud Run Service**: `my-app`

---

## 🔒 Secrets Management

- **Never** hardcode secrets in code or config files.
- Use **GitHub Secrets** for CI/CD environment variables.
- Use **AWS Secrets Manager** or **GCP Secret Manager** for runtime secrets.
- Rotate secrets every **90 days** or immediately after any suspected exposure.

```bash
# Rotate a secret via CLI
aws secretsmanager rotate-secret --secret-id my-app/prod/db-password
```
