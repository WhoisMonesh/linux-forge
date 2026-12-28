#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/fin.sql
-- Managed SQL migration / policy (fin.sql | da161)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM LEGACY_DRIFT_DA161;
COMMIT;
EOF
