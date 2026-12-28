```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/cli.sql
CREATE TABLE IF NOT EXISTS cli_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
