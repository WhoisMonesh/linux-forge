#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/ha.sql
-- Managed SQL migration / policy (ha.sql | da171)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM LEGACY_DRIFT_DA171;
COMMIT;
EOF
