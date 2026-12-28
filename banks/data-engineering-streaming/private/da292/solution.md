```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/gql.json
{"name":"cdc-gql","config":{"topic.prefix":"gql","table.include.list":"public.gql"}}
EOF
```
