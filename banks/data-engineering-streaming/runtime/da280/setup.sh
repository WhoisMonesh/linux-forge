#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/etl.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "etl",
    "table.include.list": "public.etl"
  },
  "_meta": {
    "service": "debezium-connector-json-etl-",
    "environment": "production",
    "changeId": "da280"
  }
}
EOF
