```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/chat.sql
CREATE TABLE IF NOT EXISTS chat_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
