```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/gw.json
{"name":"cdc-gw","config":{"topic.prefix":"gw","table.include.list":"public.gw"}}
EOF
```
