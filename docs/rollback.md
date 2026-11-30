# Rollback and Recovery Procedure

## 1. Application / Compose Rollback
1. Check container status and logs: `docker compose ps` and `docker compose logs --tail=50 vc-platform vc-storefront`
2. Revert to a known-good Git commit or pinned image tag in `.env` or `docker-compose.yml`.
3. Recreate services while keeping named volumes: `docker compose up -d --force-recreate && ./scripts/validate.sh`

## 2. Floci and Terraform Recovery
1. Ensure Floci is running on port `4566`: `docker start floci || true`
2. Reconcile Terraform state: `terraform -chdir=infra/floci init -input=false && terraform -chdir=infra/floci apply -auto-approve -input=false`
3. Reset Floci resources if needed: `terraform -chdir=infra/floci destroy -auto-approve -input=false`

## 3. Shutdown and Cleanup
- Preserve data volumes: `docker compose down` and `docker stop floci`
- Full reset (deletes volumes/data): `docker compose down -v` and `docker rm -f floci`
