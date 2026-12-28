```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bak.json
{"name":"cdc-bak","config":{"topic.prefix":"bak","table.include.list":"public.bak"}}
EOF
```
