#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/acct.sql
-- Managed SQL migration / policy (acct.sql | da125)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM legacy_etl_v1_dag;
COMMIT;
EOF
