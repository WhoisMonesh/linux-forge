```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/form.json
{"name":"cdc-form","config":{"topic.prefix":"form","table.include.list":"public.form"}}
EOF
```
