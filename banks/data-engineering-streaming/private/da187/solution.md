```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/acct.sql
CREATE TABLE IF NOT EXISTS acct_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
