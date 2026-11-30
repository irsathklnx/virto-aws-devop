# Testing and Troubleshooting Guide

## 1. Functional and Infrastructure Verification
- Run `./scripts/validate.sh` to check Compose container states, Storefront endpoint config, Floci S3 buckets (`virto-local-assets`, `virto-commerce-media-local`), and Terraform validation.
- Verify Platform (`8090`), Storefront (`8080`), and Floci (`4566`) endpoints/health status after startup.

## 2. Restart and Failure Scenarios
- **Container Restart / Stop Test:** Stop and restart a service (e.g., `docker compose restart vc-storefront` or stop/start `floci`), confirm named volumes preserve state, and re-run `./scripts/validate.sh`.
- **Floci / Terraform Drift Check:** If Floci stops or state differs from config, run `docker start floci` and `terraform -chdir=infra/floci plan` / `apply -auto-approve`.

## 3. Common Issues, Root Causes, and Fixes
- **Port Conflict (`8080`, `8090`, `4566` in use):** Another local process/container is bound to the port; stop the conflicting process or update port mappings in `.env` / `docker-compose.yml`.
- **Storefront Cannot Reach Platform (`Endpoint__Url` mismatch):** Incorrect service hostname/URL or Platform still starting; verify `Endpoint__Url` points to the Platform service/URL and check `docker compose logs vc-platform vc-storefront`.
