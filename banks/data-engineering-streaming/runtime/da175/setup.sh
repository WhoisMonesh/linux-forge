#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/idx.sql
-- Managed SQL migration / policy (idx.sql | da175)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM old_pipeline_dag;
COMMIT;
EOF
