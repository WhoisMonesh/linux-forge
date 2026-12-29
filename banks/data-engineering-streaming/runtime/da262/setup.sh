#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bus.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "bus",
    "table.include.list": "public.bus"
  },
  "_meta": {
    "service": "debezium-connector-json-bus-",
    "environment": "production",
    "changeId": "da262"
  }
}
EOF
