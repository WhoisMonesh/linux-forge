#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cdn.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "cdn",
    "table.include.list": "public.cdn"
  },
  "_meta": {
    "service": "debezium-connector-json-cdn-",
    "environment": "production",
    "changeId": "da266"
  }
}
EOF
