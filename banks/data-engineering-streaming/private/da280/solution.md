```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/etl.json
{"name":"cdc-etl","config":{"topic.prefix":"etl","table.include.list":"public.etl"}}
EOF
```
