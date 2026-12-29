#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/ing.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "ing",
    "table.include.list": "public.ing"
  },
  "_meta": {
    "service": "debezium-connector-json-ing-",
    "environment": "production",
    "changeId": "da301"
  }
}
EOF
