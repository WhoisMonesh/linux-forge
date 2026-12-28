```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/hook.sql
CREATE TABLE IF NOT EXISTS hook_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
