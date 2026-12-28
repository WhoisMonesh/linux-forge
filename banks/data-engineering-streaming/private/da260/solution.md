```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/blob.json
{"name":"cdc-blob","config":{"topic.prefix":"blob","table.include.list":"public.blob"}}
EOF
```
