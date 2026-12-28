```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/core.sql
CREATE TABLE IF NOT EXISTS core_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
