```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/app.sql
CREATE TABLE IF NOT EXISTS app_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
