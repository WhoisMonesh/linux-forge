```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bus.json
{"name":"cdc-bus","config":{"topic.prefix":"bus","table.include.list":"public.bus"}}
EOF
```
