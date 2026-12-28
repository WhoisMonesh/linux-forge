```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/app.json
{"name":"cdc-app","config":{"topic.prefix":"app","table.include.list":"public.app"}}
EOF
```
