```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/ha.sql
CREATE TABLE IF NOT EXISTS ha_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
