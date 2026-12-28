```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/dns.sql
CREATE TABLE IF NOT EXISTS dns_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
