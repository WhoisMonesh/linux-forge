```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/ci.sql
CREATE TABLE IF NOT EXISTS ci_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
