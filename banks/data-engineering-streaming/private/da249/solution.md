```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/acct.json
{"name":"cdc-acct","config":{"topic.prefix":"acct","table.include.list":"public.acct"}}
EOF
```
