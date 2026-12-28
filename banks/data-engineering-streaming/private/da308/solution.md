```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/map.json
{"name":"cdc-map","config":{"topic.prefix":"map","table.include.list":"public.map"}}
EOF
```
