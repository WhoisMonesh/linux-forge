```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/bill.sql
CREATE TABLE IF NOT EXISTS bill_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
