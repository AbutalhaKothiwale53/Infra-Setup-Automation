#!/usr/bin/env bash
set -euo pipefail

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is required to start LocalStack."
  exit 1
fi

docker compose up -d

echo "LocalStack started. Verify with: docker compose ps"
