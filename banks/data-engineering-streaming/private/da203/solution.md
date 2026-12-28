```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/cart.sql
CREATE TABLE IF NOT EXISTS cart_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
