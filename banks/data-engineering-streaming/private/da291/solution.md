```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/git.json
{"name":"cdc-git","config":{"topic.prefix":"git","table.include.list":"public.git"}}
EOF
```
