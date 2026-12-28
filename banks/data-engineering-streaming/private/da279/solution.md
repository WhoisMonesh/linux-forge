```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/edge.json
{"name":"cdc-edge","config":{"topic.prefix":"edge","table.include.list":"public.edge"}}
EOF
```
