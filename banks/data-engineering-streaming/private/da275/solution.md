```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/data.json
{"name":"cdc-data","config":{"topic.prefix":"data","table.include.list":"public.data"}}
EOF
```
