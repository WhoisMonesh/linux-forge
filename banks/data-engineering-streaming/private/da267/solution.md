```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cert.json
{"name":"cdc-cert","config":{"topic.prefix":"cert","table.include.list":"public.cert"}}
EOF
```
