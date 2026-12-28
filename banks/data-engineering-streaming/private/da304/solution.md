```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/key.json
{"name":"cdc-key","config":{"topic.prefix":"key","table.include.list":"public.key"}}
EOF
```
