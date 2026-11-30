#!/usr/bin/env bash
set -euo pipefail

if [ ! -f ".env" ] && [ -f ".env.example" ]; then
  cp .env.example .env
  echo "Created .env from .env.example (review values before running again)."
fi

echo "=== Starting Virto Commerce Compose Stack ==="
docker compose up -d

echo "=== Starting Floci Emulator (if not already running) ==="
if ! docker ps -a --format '{{.Names}}' | grep -q '^floci$'; then
  docker run -d --name floci -p 4566:4566 floci/floci:latest
else
  docker start floci >/dev/null || true
fi

echo "=== Applying Local Floci Terraform ==="
terraform -chdir=infra/floci init -input=false
terraform -chdir=infra/floci apply -auto-approve -input=false

echo "=== Running Validation Checks ==="
./scripts/validate.sh
