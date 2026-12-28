```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/mail.json
{"name":"cdc-mail","config":{"topic.prefix":"mail","table.include.list":"public.mail"}}
EOF
```
