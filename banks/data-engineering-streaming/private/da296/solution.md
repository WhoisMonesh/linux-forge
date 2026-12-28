```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/hook.json
{"name":"cdc-hook","config":{"topic.prefix":"hook","table.include.list":"public.hook"}}
EOF
```
