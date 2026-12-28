```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/meta.json
{"name":"cdc-meta","config":{"topic.prefix":"meta","table.include.list":"public.meta"}}
EOF
```
