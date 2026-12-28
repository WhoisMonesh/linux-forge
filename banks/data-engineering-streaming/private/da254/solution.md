```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/arch.json
{"name":"cdc-arch","config":{"topic.prefix":"arch","table.include.list":"public.arch"}}
EOF
```
