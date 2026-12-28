```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/geo.json
{"name":"cdc-geo","config":{"topic.prefix":"geo","table.include.list":"public.geo"}}
EOF
```
