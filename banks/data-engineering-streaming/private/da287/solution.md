```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/flow.json
{"name":"cdc-flow","config":{"topic.prefix":"flow","table.include.list":"public.flow"}}
EOF
```
