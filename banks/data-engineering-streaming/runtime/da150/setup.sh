#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/cron.sql
-- Managed SQL migration / policy (cron.sql | da150)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM legacy_etl_v1_dag;
COMMIT;
EOF
