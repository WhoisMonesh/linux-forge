```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/batch.json
{"name":"cdc-batch","config":{"topic.prefix":"batch","table.include.list":"public.batch"}}
EOF
```
