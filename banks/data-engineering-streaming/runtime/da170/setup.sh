#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/gw.sql
-- Managed SQL migration / policy (gw.sql | da170)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM legacy_etl_v1_dag;
COMMIT;
EOF
