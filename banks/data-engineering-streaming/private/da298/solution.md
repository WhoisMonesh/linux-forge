```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/iam.json
{"name":"cdc-iam","config":{"topic.prefix":"iam","table.include.list":"public.iam"}}
EOF
```
