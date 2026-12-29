#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/fed.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "fed",
    "table.include.list": "public.fed"
  },
  "_meta": {
    "service": "debezium-connector-json-fed-",
    "environment": "production",
    "changeId": "da283"
  }
}
EOF
