```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/job.sql
CREATE TABLE IF NOT EXISTS job_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
