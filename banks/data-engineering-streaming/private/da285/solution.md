```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/fin.json
{"name":"cdc-fin","config":{"topic.prefix":"fin","table.include.list":"public.fin"}}
EOF
```
