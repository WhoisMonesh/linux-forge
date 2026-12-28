```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/cms.sql
CREATE TABLE IF NOT EXISTS cms_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
