#!/usr/bin/env bash
set -euo pipefail
psql "$DATABASE_URL" -f db/migrations/001_initial_schema.sql
psql "$DATABASE_URL" -f db/seeds/001_core_seed.sql
psql "$DATABASE_URL" -f db/seeds/002_pilot_district10.sql
