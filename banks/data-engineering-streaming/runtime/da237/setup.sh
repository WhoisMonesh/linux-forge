#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/idx.sql
-- Managed SQL migration / policy (idx.sql | da237)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS LEGACY_DRIFT_DA237 (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
