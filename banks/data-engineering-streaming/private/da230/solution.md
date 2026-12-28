```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/gql.sql
CREATE TABLE IF NOT EXISTS gql_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
