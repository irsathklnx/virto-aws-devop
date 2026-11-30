# Virto Commerce DevOps Setup — Presentation

## 1. Overview & Goals
- Local Docker Compose stack for Virto Commerce Platform (`8090`) and Storefront (`8080`) with SQL Server, Redis, and Elasticsearch.
- Clear separation between local AWS emulation via Floci (`localhost:4566`, `infra/floci/`) and target AWS production (`infra/aws-prod/`).
- Automated deployment (`scripts/deploy.sh`), validation (`scripts/validate.sh`), GitHub Actions CI (`.github/workflows/ci.yml`), and operational/rollback docs.

## 2. Architecture & Environment Separation
- Floci emulates S3 locally (`virto-local-assets`, `virto-commerce-media-local`) for fast local setup and Terraform checks without using real AWS.
- `infra/aws-prod/` represents target AWS production infrastructure separately.
- Named Docker volumes preserve data across restarts unless `docker compose down -v` is run.

## 3. Security, CI/CD & Operations
- `.env` is ignored/kept out of Git (`.env.example` used as template); Floci uses dummy local credentials only, while production uses IAM roles, TLS, and least-privilege policies.
- CI validates shell script syntax, Docker Compose config, and Terraform across `infra/floci` and `infra/aws-prod`.

## 4. Troubleshooting, Runbook & Rollback
- Documented `vc-storefront` `unhealthy` / HTTP `500` (`StoreService` / `WithStoresAsync`) diagnostic path alongside `docs/runbook.md` and `docs/rollback.md`.
