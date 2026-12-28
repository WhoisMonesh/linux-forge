```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/hr.json
{"name":"cdc-hr","config":{"topic.prefix":"hr","table.include.list":"public.hr"}}
EOF
```
