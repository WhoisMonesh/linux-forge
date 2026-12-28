```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/auth.sql
CREATE TABLE IF NOT EXISTS auth_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
