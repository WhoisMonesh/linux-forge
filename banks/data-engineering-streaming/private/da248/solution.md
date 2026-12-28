```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/meta.sql
CREATE TABLE IF NOT EXISTS meta_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
