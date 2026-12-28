```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/key.sql
CREATE TABLE IF NOT EXISTS key_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
