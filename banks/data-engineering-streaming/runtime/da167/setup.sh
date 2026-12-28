#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/git.sql
-- Managed SQL migration / policy (git.sql | da167)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM LEGACY_DRIFT_DA167;
COMMIT;
EOF
