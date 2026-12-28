```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/bus.sql
CREATE TABLE IF NOT EXISTS bus_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
