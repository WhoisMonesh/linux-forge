```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/cron.sql
CREATE TABLE IF NOT EXISTS cron_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
