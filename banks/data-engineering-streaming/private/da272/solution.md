```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/core.json
{"name":"cdc-core","config":{"topic.prefix":"core","table.include.list":"public.core"}}
EOF
```
