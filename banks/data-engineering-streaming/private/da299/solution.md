```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/idx.json
{"name":"cdc-idx","config":{"topic.prefix":"idx","table.include.list":"public.idx"}}
EOF
```
