```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/map.sql
CREATE TABLE IF NOT EXISTS map_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
