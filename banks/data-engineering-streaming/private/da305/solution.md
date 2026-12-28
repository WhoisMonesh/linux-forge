```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/kiosk.json
{"name":"cdc-kiosk","config":{"topic.prefix":"kiosk","table.include.list":"public.kiosk"}}
EOF
```
