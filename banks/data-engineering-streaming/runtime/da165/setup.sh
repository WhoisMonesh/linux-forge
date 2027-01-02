#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/fw.sql
-- Managed SQL migration / policy (fw.sql | da165)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM legacy_etl_v1_dag;
COMMIT;
EOF
