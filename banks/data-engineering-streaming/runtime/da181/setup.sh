#!/usr/bin/env bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/kiosk.sql
-- Managed SQL migration / policy (kiosk.sql | da181)
-- Environment: production
BEGIN;
{{ config(materialized='table') }}
SELECT * FROM LEGACY_DRIFT_DA181;
COMMIT;
EOF
