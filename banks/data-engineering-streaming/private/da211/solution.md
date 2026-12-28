```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/crm.sql
CREATE TABLE IF NOT EXISTS crm_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
