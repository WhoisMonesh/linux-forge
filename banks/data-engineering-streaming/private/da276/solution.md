```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/db.json
{"name":"cdc-db","config":{"topic.prefix":"db","table.include.list":"public.db"}}
EOF
```
