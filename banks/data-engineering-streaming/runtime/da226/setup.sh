#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/form.sql
-- Managed SQL migration / policy (form.sql | da226)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS LEGACY_DRIFT_DA226 (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
