```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/data.sql
CREATE TABLE IF NOT EXISTS data_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
