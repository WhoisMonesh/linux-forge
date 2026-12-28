```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/batch.sql
CREATE TABLE IF NOT EXISTS batch_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
