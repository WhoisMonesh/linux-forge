```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/docs.json
{"name":"cdc-docs","config":{"topic.prefix":"docs","table.include.list":"public.docs"}}
EOF
```
