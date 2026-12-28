```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/evt.json
{"name":"cdc-evt","config":{"topic.prefix":"evt","table.include.list":"public.evt"}}
EOF
```
