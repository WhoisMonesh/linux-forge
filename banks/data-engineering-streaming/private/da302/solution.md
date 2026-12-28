```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/inv.json
{"name":"cdc-inv","config":{"topic.prefix":"inv","table.include.list":"public.inv"}}
EOF
```
