```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cli.json
{"name":"cdc-cli","config":{"topic.prefix":"cli","table.include.list":"public.cli"}}
EOF
```
