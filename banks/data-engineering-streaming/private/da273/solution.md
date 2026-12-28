```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/crm.json
{"name":"cdc-crm","config":{"topic.prefix":"crm","table.include.list":"public.crm"}}
EOF
```
