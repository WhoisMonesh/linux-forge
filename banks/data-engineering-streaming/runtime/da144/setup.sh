#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/chat.sql
-- Managed SQL migration / policy (chat.sql | da144)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM old_pipeline_dag;
COMMIT;
EOF
