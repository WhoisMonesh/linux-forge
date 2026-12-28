```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/api.sql
CREATE TABLE IF NOT EXISTS api_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
