# Final Presentation Guide (10-15 Minutes)
1. **Architecture & Choices:** Compose stack + Floci (`:4566`) vs. separated `infra/aws-prod/` target.
2. **Deployment & Walkthrough:** `./scripts/deploy.sh`, `./scripts/validate.sh`, ports `8080`/`8090`, and Floci buckets.
3. **IaC, Automation & Security:** Terraform (`infra/floci` vs `infra/aws-prod`), `.github/workflows/ci.yml`, secret hygiene, and prod security gaps.
4. **Troubleshooting, Cost & Future Work:** Storefront `500` (`WithStoresAsync`) root cause/fix path, rollback/persistence, AWS cost assumptions, and pinning `:latest` tags.
