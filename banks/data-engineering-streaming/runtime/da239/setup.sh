#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/ing.sql
-- Managed SQL migration / policy (ing.sql | da239)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS LEGACY_DRIFT_DA239 (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
