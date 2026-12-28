```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/inv.sql
CREATE TABLE IF NOT EXISTS inv_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
