```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/ing.json
{"name":"cdc-ing","config":{"topic.prefix":"ing","table.include.list":"public.ing"}}
EOF
```
