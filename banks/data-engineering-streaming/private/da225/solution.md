```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/flow.sql
CREATE TABLE IF NOT EXISTS flow_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
