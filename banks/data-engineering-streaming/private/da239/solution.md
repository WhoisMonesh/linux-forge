```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/ing.sql
CREATE TABLE IF NOT EXISTS ing_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
