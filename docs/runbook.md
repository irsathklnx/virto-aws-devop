# Operational Runbook — Virto Commerce Local & Floci Stack

## 1. Environment and Startup
- Copy `.env.example` to `.env` before first run and never commit `.env`.
- Run `./scripts/deploy.sh` to start Docker Compose (`vc-platform` on `8090`, `vc-storefront` on `8080`, SQL Server, Redis, Elasticsearch), start Floci (`localhost:4566`), and apply `infra/floci/` Terraform resources.

## 2. Health and State Verification
- Run `./scripts/validate.sh` after deployments, restarts, or configuration updates.
- Confirm S3 buckets (`virto-local-assets`, `virto-commerce-media-local`) via AWS CLI with `--endpoint-url http://localhost:4566` and verify `terraform -chdir=infra/floci validate`.

## 3. Incident Handling (Storefront 500 / Unhealthy)
- If `vc-storefront` reports `unhealthy` or returns HTTP `500` in `StoreService` / `WithStoresAsync`, check `docker compose ps` and `docker compose logs --tail=60 vc-platform vc-storefront`.
- Confirm `vc-platform` is up and reachable (`VirtoCommerce__Platform__Url` / `Endpoint__Url`), allow Platform initialization to finish if newly started, and restart Storefront (`docker compose restart vc-storefront`).

## 4. Rollback and Volume Safety
- Follow `docs/rollback.md` to revert commits/image tags and run `docker compose up -d --force-recreate`.
- Use `docker compose down` to preserve named volumes; only run `docker compose down -v` when intentionally wiping local data.
