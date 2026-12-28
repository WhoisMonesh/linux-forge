```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/grpc.sql
CREATE TABLE IF NOT EXISTS grpc_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
