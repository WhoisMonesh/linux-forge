```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/bak.sql
CREATE TABLE IF NOT EXISTS bak_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
