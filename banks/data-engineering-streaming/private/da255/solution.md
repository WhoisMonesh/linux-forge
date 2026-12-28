```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/auth.json
{"name":"cdc-auth","config":{"topic.prefix":"auth","table.include.list":"public.auth"}}
EOF
```
