```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/arch.sql
CREATE TABLE IF NOT EXISTS arch_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
