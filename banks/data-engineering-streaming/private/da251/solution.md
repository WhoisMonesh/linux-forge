```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/alert.json
{"name":"cdc-alert","config":{"topic.prefix":"alert","table.include.list":"public.alert"}}
EOF
```
