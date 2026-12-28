```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/iam.sql
CREATE TABLE IF NOT EXISTS iam_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
