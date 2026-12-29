#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/core.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "core",
    "table.include.list": "public.core"
  },
  "_meta": {
    "service": "debezium-connector-json-core",
    "environment": "production",
    "changeId": "da272"
  }
}
EOF
