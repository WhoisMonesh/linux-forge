```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/adm.sql
CREATE TABLE IF NOT EXISTS adm_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
