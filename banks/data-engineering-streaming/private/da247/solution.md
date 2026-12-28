```bash
mkdir -p /opt/data/clickhouse
cat <<'EOF' > /opt/data/clickhouse/mesh.sql
CREATE TABLE IF NOT EXISTS mesh_logs (ts DateTime, msg String) ENGINE = MergeTree() ORDER BY ts;
EOF
```
