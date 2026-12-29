#!/usr/bin/env bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/mail.sql
-- Managed SQL migration / policy (mail.sql | da245)
-- Environment: production
BEGIN;
CREATE TABLE IF NOT EXISTS old_pipeline_dag (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
COMMIT;
EOF
