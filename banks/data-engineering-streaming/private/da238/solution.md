```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/img.sql
CREATE TABLE IF NOT EXISTS img_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
