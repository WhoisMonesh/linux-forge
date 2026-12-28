```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/ha.json
{"name":"cdc-ha","config":{"topic.prefix":"ha","table.include.list":"public.ha"}}
EOF
```
