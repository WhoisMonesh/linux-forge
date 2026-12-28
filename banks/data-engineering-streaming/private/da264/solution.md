```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/calc.json
{"name":"cdc-calc","config":{"topic.prefix":"calc","table.include.list":"public.calc"}}
EOF
```
