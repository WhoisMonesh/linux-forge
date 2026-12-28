```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/cert.sql
CREATE TABLE IF NOT EXISTS cert_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
