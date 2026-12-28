```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/auto.sql
CREATE TABLE IF NOT EXISTS auto_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
