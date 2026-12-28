```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cdn.json
{"name":"cdc-cdn","config":{"topic.prefix":"cdn","table.include.list":"public.cdn"}}
EOF
```
