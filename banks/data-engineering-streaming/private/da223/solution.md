```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/fin.sql
CREATE TABLE IF NOT EXISTS fin_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
