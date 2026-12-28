```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/cdn.sql
CREATE TABLE IF NOT EXISTS cdn_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
