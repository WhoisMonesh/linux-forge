```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/fw.json
{"name":"cdc-fw","config":{"topic.prefix":"fw","table.include.list":"public.fw"}}
EOF
```
