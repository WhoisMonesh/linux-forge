```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/gw.sql
CREATE TABLE IF NOT EXISTS gw_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
