```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/db.sql
CREATE TABLE IF NOT EXISTS db_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
