```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/log.json
{"name":"cdc-log","config":{"topic.prefix":"log","table.include.list":"public.log"}}
EOF
```
