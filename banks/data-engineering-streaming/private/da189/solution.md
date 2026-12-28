```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/alert.sql
CREATE TABLE IF NOT EXISTS alert_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
