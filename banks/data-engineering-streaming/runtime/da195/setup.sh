#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/bak.sql
-- Managed SQL migration / policy (bak.sql | da195)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS LEGACY_DRIFT_DA195 (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
