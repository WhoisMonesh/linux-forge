```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/log.sql
CREATE TABLE IF NOT EXISTS log_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
