#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/flag.sql
-- Managed SQL migration / policy (flag.sql | da224)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS old_pipeline_dag (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
