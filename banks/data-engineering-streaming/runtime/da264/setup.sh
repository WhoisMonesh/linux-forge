#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/calc.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "calc",
    "table.include.list": "public.calc"
  },
  "_meta": {
    "service": "debezium-connector-json-calc",
    "environment": "production",
    "changeId": "da264"
  }
}
EOF
