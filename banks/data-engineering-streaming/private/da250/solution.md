```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/adm.json
{"name":"cdc-adm","config":{"topic.prefix":"adm","table.include.list":"public.adm"}}
EOF
```
