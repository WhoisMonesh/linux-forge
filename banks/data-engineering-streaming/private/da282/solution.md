```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/exp.json
{"name":"cdc-exp","config":{"topic.prefix":"exp","table.include.list":"public.exp"}}
EOF
```
