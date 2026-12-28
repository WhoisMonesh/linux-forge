```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/edge.sql
CREATE TABLE IF NOT EXISTS edge_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
