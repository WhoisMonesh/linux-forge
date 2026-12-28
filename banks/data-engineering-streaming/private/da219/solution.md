```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/evt.sql
CREATE TABLE IF NOT EXISTS evt_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
