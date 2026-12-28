```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/form.sql
CREATE TABLE IF NOT EXISTS form_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
