```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/grpc.json
{"name":"cdc-grpc","config":{"topic.prefix":"grpc","table.include.list":"public.grpc"}}
EOF
```
