```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/ci.json
{"name":"cdc-ci","config":{"topic.prefix":"ci","table.include.list":"public.ci"}}
EOF
```
