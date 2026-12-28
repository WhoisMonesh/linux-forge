```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/mail.sql
CREATE TABLE IF NOT EXISTS mail_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
