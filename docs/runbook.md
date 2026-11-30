# Virto Commerce Deployment Runbook

## 1. Architecture Diagram
```text
[Client / Browser] -> (:8080) vc-storefront -> (:8090) vc-platform
                                            |-> MSSQL 2022, Redis 7.4, Elasticsearch 8.15.3
                                            |-> Floci (:4566) [Local S3: virto-local-assets, virto-commerce-media-local]
Target AWS (infra/aws-prod/): ALB -> Private Compute (ECS/EC2) -> RDS, ElastiCache, S3, Secrets Manager, CloudWatch
```

## 2. Prerequisites and Tool Versions
- Docker & Docker Compose, Terraform, AWS CLI, and Git.
- Observed images: `virtocommerce/platform:latest`, `virtocommerce/storefront:latest`, `mcr.microsoft.com/mssql/server:2022-CU16-ubuntu-22.04`, `redis:7.4.1-alpine`, `docker.elastic.co/elasticsearch/elasticsearch:8.15.3`, `floci/floci:latest` (`sha256:8e4febf54c41f18b68d7970e81143fea68ed5f50c54688fae0f23a122587a7b5`).

## 3. Repository Structure
- `docker-compose.yml`, `.env.example`, `.gitignore`, `README.md`, `.github/workflows/ci.yml`, `scripts/deploy.sh`, `scripts/validate.sh`, `infra/floci/`, `infra/aws-prod/`, and `docs/`.

## 4. Environment Variables and Configuration
- Copy `.env.example` to `.env` (never commit `.env` or secrets); configure Platform/Storefront URLs, DB/cache/search settings, and Floci endpoint (`http://localhost:4566`).

## 5. Local Setup and Deployment Steps
- Run `./scripts/deploy.sh` to start Compose services, start Floci, and apply `infra/floci/` Terraform resources.

## 6. Floci Setup and Resource Provisioning
- Floci runs locally on `http://localhost:4566` (emulating S3; local emulation is not a real AWS deployment). Provision buckets with `terraform -chdir=infra/floci init && terraform -chdir=infra/floci apply -auto-approve`.

## 7. Real AWS Deployment Design and Implementation Steps
- Target `infra/aws-prod/` uses multi-AZ networking, ALB with TLS/HTTPS, private compute (ECS/EC2), managed RDS/ElastiCache/S3, IAM roles, Secrets Manager, and CloudWatch (provision only after explicit authorization).

## 8. Network Ports and Application Endpoints
- Storefront: `http://localhost:8080` | Platform: `http://localhost:8090` | Floci: `http://localhost:4566` | Redis: `127.0.0.1:6379`.

## 9. Database Initialization and Persistence
- Named Docker volumes persist MSSQL, Redis, Elasticsearch, and app data across restarts unless `docker compose down -v` is executed.

## 10. Health Checks and Testing Procedures
- Run `./scripts/validate.sh`, verify container health/logs, restart a container to verify volume persistence, and test Floci S3 bucket listing.

## 11. Logs, Troubleshooting, and Common Errors
- Inspect `docker compose logs vc-platform vc-storefront`; `StoreService` / `WithStoresAsync` HTTP `500` indicates Platform reachability/startup timing or store/endpoint configuration mismatch.

## 12. Security Considerations
- Local uses dummy Floci credentials only and `.env` is excluded from Git; real AWS production adds IAM least privilege, private subnets, TLS/HTTPS, secret rotation, image scanning, and alerts.

## 13. Backup, Restore, and Rollback Procedures
- Back up volumes/databases regularly; rollback via `git checkout` / image tag revert and `docker compose up -d --force-recreate` (see `docs/rollback.md`).

## 14. Cleanup and Resource Deletion Instructions
- Stop stack with `docker compose down` (or `docker compose down -v` to remove named volumes) and destroy Floci resources with `terraform -chdir=infra/floci destroy -auto-approve`.

## 15. Estimated AWS Monthly Costs and Assumptions
- Estimated placeholder range (~$150-$450+/month depending on instance/RDS/ElastiCache sizes, traffic, and log/storage retention; verify exact AWS Pricing calculator rates before provisioning).

## 16. Known Limitations and Recommended Improvements
- Floci emulates only supported AWS APIs locally; pin production image tags instead of `:latest`, scan images in CI, add automated integration/health tests, and resolve Storefront `500` startup timing.
