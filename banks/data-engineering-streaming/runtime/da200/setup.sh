#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/bus.sql
-- Managed SQL migration / policy (bus.sql | da200)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS LEGACY_DRIFT_DA200 (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
