#!/bin/sh
# Validate an already populated local synthetic PostgreSQL demo.
# Run from the repository root; does not start, import, or delete anything.
set -eu
cd "$(dirname "$0")/.."
docker compose exec -T db psql -X -U incident_demo -d incident_demo \
  -v ON_ERROR_STOP=1 \
  -f /workspace/sql/03_postgres_smoke_checks.sql \
  -f /workspace/sql/04_daily_view_parity.sql
