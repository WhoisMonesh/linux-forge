#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/fin.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "fin",
    "table.include.list": "public.fin"
  },
  "_meta": {
    "service": "debezium-connector-json-fin-",
    "environment": "production",
    "changeId": "da285"
  }
}
EOF
