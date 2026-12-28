```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/boot.json
{"name":"cdc-boot","config":{"topic.prefix":"boot","table.include.list":"public.boot"}}
EOF
```
