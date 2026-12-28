```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/file.sql
CREATE TABLE IF NOT EXISTS file_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
