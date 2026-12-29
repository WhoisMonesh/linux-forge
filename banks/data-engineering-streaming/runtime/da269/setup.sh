#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/ci.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "ci",
    "table.include.list": "public.ci"
  },
  "_meta": {
    "service": "debezium-connector-json-ci-c",
    "environment": "production",
    "changeId": "da269"
  }
}
EOF
