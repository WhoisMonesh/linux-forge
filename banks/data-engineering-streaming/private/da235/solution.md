```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/hr.sql
CREATE TABLE IF NOT EXISTS hr_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
