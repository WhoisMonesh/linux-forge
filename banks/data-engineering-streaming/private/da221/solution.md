```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/fed.sql
CREATE TABLE IF NOT EXISTS fed_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
