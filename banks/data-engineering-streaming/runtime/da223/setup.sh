#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/fin.sql
-- Managed SQL migration / policy (fin.sql | da223)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS legacy_etl_v1_dag (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
