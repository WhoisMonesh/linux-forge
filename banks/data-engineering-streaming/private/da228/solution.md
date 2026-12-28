```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/geo.sql
CREATE TABLE IF NOT EXISTS geo_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
