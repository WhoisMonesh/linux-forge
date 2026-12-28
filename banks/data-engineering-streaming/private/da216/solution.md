```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/docs.sql
CREATE TABLE IF NOT EXISTS docs_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
