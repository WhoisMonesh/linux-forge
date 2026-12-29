#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/log.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "log",
    "table.include.list": "public.log"
  },
  "_meta": {
    "service": "debezium-connector-json-log-",
    "environment": "production",
    "changeId": "da306"
  }
}
EOF
