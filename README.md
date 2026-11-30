# Virto Commerce Local & AWS DevOps Setup

## Overview
Local Docker Compose deployment for Virto Commerce Platform (`8090`) and Storefront (`8080`) with SQL Server, Redis, Elasticsearch, Floci local AWS emulation (`localhost:4566`), Terraform (`infra/floci/` vs. `infra/aws-prod/`), and CI/CD automation.

## Quick Start
1. Copy `.env.example` to `.env` and review settings.
2. Start the stack, Floci, and Terraform resources: `./scripts/deploy.sh`
3. Run validation checks: `./scripts/validate.sh`

## Project Structure & Docs
- `infra/floci/` — Local Floci Terraform configuration and S3 buckets (`virto-local-assets`, `virto-commerce-media-local`).
- `infra/aws-prod/` — Separated target AWS production Terraform skeleton (not for local emulation).
- `scripts/deploy.sh` & `scripts/validate.sh` — Setup, deployment, and verification scripts.
- `.github/workflows/ci.yml` — CI validation workflow.
- `docs/architecture.md` — Architecture, ports, persistence, Floci vs. AWS notes, and observed image versions.
- `docs/security-operations.md` — Secrets, IAM, network/TLS, backups, and monitoring guidance.
- `docs/testing-troubleshooting.md` — Health checks, failure/restart scenarios, and common fixes.
- `docs/rollback.md` — Application, Floci/Terraform, and volume cleanup recovery procedure.
