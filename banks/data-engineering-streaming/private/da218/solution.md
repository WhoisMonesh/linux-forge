```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/etl.sql
CREATE TABLE IF NOT EXISTS etl_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
