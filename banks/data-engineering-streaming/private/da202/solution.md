```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/calc.sql
CREATE TABLE IF NOT EXISTS calc_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
