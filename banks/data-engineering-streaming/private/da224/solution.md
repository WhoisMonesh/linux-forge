```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/flag.sql
CREATE TABLE IF NOT EXISTS flag_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
