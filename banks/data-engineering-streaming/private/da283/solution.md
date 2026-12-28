```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/fed.json
{"name":"cdc-fed","config":{"topic.prefix":"fed","table.include.list":"public.fed"}}
EOF
```
