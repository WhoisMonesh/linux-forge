```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/idx.sql
CREATE TABLE IF NOT EXISTS idx_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
