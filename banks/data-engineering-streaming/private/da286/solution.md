```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/flag.json
{"name":"cdc-flag","config":{"topic.prefix":"flag","table.include.list":"public.flag"}}
EOF
```
