```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/dns.json
{"name":"cdc-dns","config":{"topic.prefix":"dns","table.include.list":"public.dns"}}
EOF
```
