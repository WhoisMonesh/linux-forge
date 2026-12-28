```bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/job.json
{"name":"cdc-job","config":{"topic.prefix":"job","table.include.list":"public.job"}}
EOF
```
