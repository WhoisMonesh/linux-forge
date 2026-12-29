#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/gql.sql
-- Managed SQL migration / policy (gql.sql | da230)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS old_pipeline_dag (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
