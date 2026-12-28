```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/exp.sql
CREATE TABLE IF NOT EXISTS exp_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
