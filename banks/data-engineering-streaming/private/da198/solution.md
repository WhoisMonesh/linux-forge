```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/blob.sql
CREATE TABLE IF NOT EXISTS blob_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
