#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/data.sql
-- Managed SQL migration / policy (data.sql | da151)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM legacy_etl_v1_dag;
COMMIT;
EOF
