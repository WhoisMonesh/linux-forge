#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/hr.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "hr",
    "table.include.list": "public.hr"
  },
  "_meta": {
    "service": "debezium-connector-json-hr-c",
    "environment": "production",
    "changeId": "da297"
  }
}
EOF
