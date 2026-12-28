```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/auto.json
{"name":"cdc-auto","config":{"topic.prefix":"auto","table.include.list":"public.auto"}}
EOF
```
