```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/kiosk.sql
CREATE TABLE IF NOT EXISTS kiosk_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
