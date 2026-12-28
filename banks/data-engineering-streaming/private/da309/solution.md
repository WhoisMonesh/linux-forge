```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/mesh.json
{"name":"cdc-mesh","config":{"topic.prefix":"mesh","table.include.list":"public.mesh"}}
EOF
```
