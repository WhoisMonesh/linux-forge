```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/git.sql
CREATE TABLE IF NOT EXISTS git_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
