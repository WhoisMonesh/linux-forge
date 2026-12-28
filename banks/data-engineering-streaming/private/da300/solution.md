```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/img.json
{"name":"cdc-img","config":{"topic.prefix":"img","table.include.list":"public.img"}}
EOF
```
