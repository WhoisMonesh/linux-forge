```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/cache.sql
CREATE TABLE IF NOT EXISTS cache_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
