```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cache.json
{"name":"cdc-cache","config":{"topic.prefix":"cache","table.include.list":"public.cache"}}
EOF
```
