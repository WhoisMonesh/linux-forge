```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/boot.sql
CREATE TABLE IF NOT EXISTS boot_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
