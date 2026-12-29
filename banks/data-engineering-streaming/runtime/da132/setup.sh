#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/auto.sql
-- Managed SQL migration / policy (auto.sql | da132)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM old_pipeline_dag;
COMMIT;
EOF
