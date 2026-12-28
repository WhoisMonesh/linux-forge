```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/api.json
{"name":"cdc-api","config":{"topic.prefix":"api","table.include.list":"public.api"}}
EOF
```
