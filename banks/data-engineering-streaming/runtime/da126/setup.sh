#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/adm.sql
-- Managed SQL migration / policy (adm.sql | da126)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM LEGACY_DRIFT_DA126;
COMMIT;
EOF
