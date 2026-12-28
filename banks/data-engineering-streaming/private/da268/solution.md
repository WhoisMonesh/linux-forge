```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/chat.json
{"name":"cdc-chat","config":{"topic.prefix":"chat","table.include.list":"public.chat"}}
EOF
```
