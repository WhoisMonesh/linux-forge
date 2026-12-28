```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cron.json
{"name":"cdc-cron","config":{"topic.prefix":"cron","table.include.list":"public.cron"}}
EOF
```
