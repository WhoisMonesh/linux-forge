#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/docs.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "docs",
    "table.include.list": "public.docs"
  },
  "_meta": {
    "service": "debezium-connector-json-docs",
    "environment": "production",
    "changeId": "da278"
  }
}
EOF
