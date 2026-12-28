```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bill.json
{"name":"cdc-bill","config":{"topic.prefix":"bill","table.include.list":"public.bill"}}
EOF
```
