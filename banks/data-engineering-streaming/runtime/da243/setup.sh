#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/kiosk.sql
-- Managed SQL migration / policy (kiosk.sql | da243)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS old_pipeline_dag (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
