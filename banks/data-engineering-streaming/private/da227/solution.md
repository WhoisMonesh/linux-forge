```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/fw.sql
CREATE TABLE IF NOT EXISTS fw_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
