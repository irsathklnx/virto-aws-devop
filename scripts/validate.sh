#!/usr/bin/env bash
set -euo pipefail

echo "=== 1. Docker Compose Services ==="
docker compose ps

echo "=== 2. Check Storefront Platform URL Config ==="
docker exec vc-storefront env | grep -E "Endpoint__Url|VirtoCommerce__Platform__Url" || true

echo "=== 3. Check Floci & Emulated S3 ==="
aws --endpoint-url "${AWS_ENDPOINT_URL:-http://localhost:4566}" s3 ls || true

echo "=== 4. Validate Terraform (Floci) ==="
terraform -chdir=infra/floci validate
