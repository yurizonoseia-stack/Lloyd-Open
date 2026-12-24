#!/usr/bin/env bash
# Trigger a manual DB snapshot inside the running Lloyd Open container.
set -euo pipefail
cd "$(dirname "$0")"

if ! docker ps --format '{{.Names}}' | grep -q '^lloyd-open$'; then
  echo "Error: lloyd-open container is not running." >&2
  exit 1
fi

docker exec -w /app/packages/server lloyd-open \
  node --import tsx/esm src/scripts/snapshot.ts
