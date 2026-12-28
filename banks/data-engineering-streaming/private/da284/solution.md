```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/file.json
{"name":"cdc-file","config":{"topic.prefix":"file","table.include.list":"public.file"}}
EOF
```
