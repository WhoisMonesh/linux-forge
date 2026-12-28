```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cms.json
{"name":"cdc-cms","config":{"topic.prefix":"cms","table.include.list":"public.cms"}}
EOF
```
